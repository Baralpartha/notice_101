import 'dart:async';

import 'package:notice_101/core/errors/app_failure.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';
import 'package:notice_101/features/notices/presentation/providers/notices_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notices_controller.g.dart';

class NoticesState {
  const NoticesState({
    required this.notices,
    this.filter = NoticeFilter.all,
    this.category,
    this.expandedId,
    this.pendingIds = const <String>{},
  });

  final List<Notice> notices;
  final NoticeFilter filter;
  final NoticeCategory? category;
  final String? expandedId;
  final Set<String> pendingIds;

  NoticesState copyWith({
    List<Notice>? notices,
    NoticeFilter? filter,
    Object? category = _sentinel,
    Object? expandedId = _sentinel,
    Set<String>? pendingIds,
  }) {
    return NoticesState(
      notices: notices ?? this.notices,
      filter: filter ?? this.filter,
      category: identical(category, _sentinel)
          ? this.category
          : category as NoticeCategory?,
      expandedId: identical(expandedId, _sentinel)
          ? this.expandedId
          : expandedId as String?,
      pendingIds: pendingIds ?? this.pendingIds,
    );
  }

  static const Object _sentinel = Object();
}

@riverpod
class NoticesController extends _$NoticesController {
  @override
  Future<NoticesState> build() async {
    final notices = await ref.watch(getNoticesProvider).call();
    return NoticesState(notices: notices);
  }

  NoticesState? get _current => state.asData?.value;

  Future<void> refresh() async {
    final current = _current;
    state = const AsyncLoading<NoticesState>();
    state = await AsyncValue.guard(() async {
      final notices = await ref.read(getNoticesProvider).call();
      return NoticesState(
        notices: notices,
        filter: current?.filter ?? NoticeFilter.all,
        category: current?.category,
      );
    });
  }

  void setFilter(NoticeFilter filter) {
    final current = _current;
    if (current == null) return;
    state = AsyncData(current.copyWith(filter: filter));
  }

  void setCategory(NoticeCategory? category) {
    final current = _current;
    if (current == null) return;
    state = AsyncData(current.copyWith(category: category));
  }

  Future<AppFailure?> toggleExpanded(String id) async {
    final current = _current;
    if (current == null) return null;
    final bool isExpanded = current.expandedId == id;
    final Notice notice = current.notices.firstWhere((Notice n) => n.id == id);
    if (isExpanded) {
      state = AsyncData(current.copyWith(expandedId: null));
      return null;
    }
    state = AsyncData(current.copyWith(expandedId: id));
    if (!notice.isRead) {
      return _markReadOptimistic(id);
    }
    return null;
  }

  Future<AppFailure?> _markReadOptimistic(String id) async {
    final current = _current;
    if (current == null || current.pendingIds.contains(id)) return null;
    final Notice target = current.notices.firstWhere((Notice n) => n.id == id);
    if (target.isRead) return null;
    final List<Notice> previous = current.notices;
    final Set<String> pending = {...current.pendingIds, id};
    state = AsyncData(
      current.copyWith(
        pendingIds: pending,
        notices: previous
            .map((Notice n) => n.id == id ? n.copyWith(isRead: true) : n)
            .toList(),
      ),
    );
    try {
      await ref.read(markNoticeReadProvider).call(id);
      final latest = _current;
      if (latest == null) return null;
      state = AsyncData(
        latest.copyWith(pendingIds: <String>{...latest.pendingIds}..remove(id)),
      );
      return null;
    } catch (e) {
      final latest = _current;
      if (latest != null) {
        state = AsyncData(
          latest.copyWith(
            pendingIds: <String>{...latest.pendingIds}..remove(id),
            notices: latest.notices
                .map((Notice n) => n.id == id ? n.copyWith(isRead: false) : n)
                .toList(),
          ),
        );
      }
      return e is AppFailure ? e : const ServerFailure();
    }
  }

  Future<AppFailure?> markRead(String id) => _markReadOptimistic(id);

  bool _markAllInFlight = false;

  Future<AppFailure?> markAllRead() async {
    final current = _current;
    if (current == null || _markAllInFlight) return null;
    final List<Notice> unread = current.notices
        .where((Notice n) => !n.isRead)
        .toList();
    if (unread.isEmpty) return null;
    _markAllInFlight = true;
    final List<Notice> previous = current.notices;
    state = AsyncData(
      current.copyWith(
        notices: previous.map((Notice n) => n.copyWith(isRead: true)).toList(),
      ),
    );
    try {
      await ref.read(markAllReadProvider).call();
      _markAllInFlight = false;
      return null;
    } catch (e) {
      final latest = _current;
      if (latest != null) {
        final Set<String> previouslyUnread = unread
            .map((Notice n) => n.id)
            .toSet();
        state = AsyncData(
          latest.copyWith(
            notices: latest.notices
                .map(
                  (Notice n) => previouslyUnread.contains(n.id)
                      ? n.copyWith(isRead: false)
                      : n,
                )
                .toList(),
          ),
        );
      }
      _markAllInFlight = false;
      return e is AppFailure ? e : const ServerFailure();
    }
  }

  Future<AppFailure?> setRead(String id, bool isRead) async {
    final current = _current;
    if (current == null || current.pendingIds.contains(id)) return null;
    final Notice target = current.notices.firstWhere((Notice n) => n.id == id);
    if (target.isRead == isRead) return null;
    if (isRead) {
      return _markReadOptimistic(id);
    }
    state = AsyncData(
      current.copyWith(
        notices: current.notices
            .map((Notice n) => n.id == id ? n.copyWith(isRead: false) : n)
            .toList(),
      ),
    );
    await ref.read(markNoticeUnreadProvider).call(id);
    return null;
  }
}

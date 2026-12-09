import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/errors/app_failure.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';
import 'package:notice_101/features/notices/domain/repositories/notices_repository.dart';
import 'package:notice_101/features/notices/presentation/providers/notices_controller.dart';
import 'package:notice_101/features/notices/presentation/providers/notices_providers.dart';

class _FakeRepo implements NoticesRepository {
  _FakeRepo(this.items);
  List<Notice> items;
  bool failMarkRead = false;
  bool failMarkAll = false;
  int markReadCalls = 0;
  int markAllCalls = 0;

  @override
  Future<List<Notice>> fetchNotices({
    NoticeFilter filter = NoticeFilter.all,
  }) async {
    final list = filter == NoticeFilter.unread
        ? items.where((n) => !n.isRead).toList()
        : items;
    return list.map((n) => n).toList();
  }

  @override
  Future<int> markAllRead() async {
    markAllCalls++;
    if (failMarkAll) throw const ServerFailure();
    items = items.map((n) => n.copyWith(isRead: true)).toList();
    return items.length;
  }

  @override
  Future<void> markRead(String id) async {
    markReadCalls++;
    if (failMarkRead) throw const ServerFailure();
    items = items
        .map((n) => n.id == id ? n.copyWith(isRead: true) : n)
        .toList();
  }

  @override
  Future<void> markUnread(String id) async {
    items = items
        .map((n) => n.id == id ? n.copyWith(isRead: false) : n)
        .toList();
  }
}

Notice _n(String id, {bool isRead = false}) => Notice(
  id: id,
  category: NoticeCategory.general,
  titleEn: 't$id',
  titleBn: 'b$id',
  bodyEn: 'be$id',
  bodyBn: 'bb$id',
  publishedAt: DateTime(2026, 1, 1, 9),
  isRead: isRead,
);

void main() {
  group('NoticesController', () {
    test('optimistic mark read then persists', () async {
      final repo = _FakeRepo([_n('1'), _n('2', isRead: true)]);
      final container = ProviderContainer(
        overrides: [noticesRepositoryProvider.overrideWithValue(repo)],
      );
      addTearDown(container.dispose);
      await container.read(noticesControllerProvider.future);

      final future = container
          .read(noticesControllerProvider.notifier)
          .toggleExpanded('1');
      expect(
        container.read(noticesControllerProvider).value!.notices.first.isRead,
        isTrue,
      );
      final failure = await future;
      expect(failure, isNull);
      expect(repo.markReadCalls, 1);
    });

    test('rollback mark read on failure', () async {
      final repo = _FakeRepo([_n('1')])..failMarkRead = true;
      final container = ProviderContainer(
        overrides: [noticesRepositoryProvider.overrideWithValue(repo)],
      );
      addTearDown(container.dispose);
      await container.read(noticesControllerProvider.future);

      final failure = await container
          .read(noticesControllerProvider.notifier)
          .toggleExpanded('1');
      expect(failure, isA<ServerFailure>());
      final state = container.read(noticesControllerProvider).value!;
      expect(state.notices.first.isRead, isFalse);
    });

    test('double-tap guard prevents duplicate save', () async {
      final repo = _FakeRepo([_n('1')]);
      final container = ProviderContainer(
        overrides: [noticesRepositoryProvider.overrideWithValue(repo)],
      );
      addTearDown(container.dispose);
      await container.read(noticesControllerProvider.future);

      final f1 = container
          .read(noticesControllerProvider.notifier)
          .markRead('1');
      final f2 = container
          .read(noticesControllerProvider.notifier)
          .markRead('1');
      await Future.wait([f1, f2]);
      expect(repo.markReadCalls, 1);
    });

    test('mark all read rolls back only changed items on failure', () async {
      final repo = _FakeRepo([_n('1'), _n('2', isRead: true), _n('3')])
        ..failMarkAll = true;
      final container = ProviderContainer(
        overrides: [noticesRepositoryProvider.overrideWithValue(repo)],
      );
      addTearDown(container.dispose);
      await container.read(noticesControllerProvider.future);

      final failure = await container
          .read(noticesControllerProvider.notifier)
          .markAllRead();
      expect(failure, isA<ServerFailure>());
      final items = container.read(noticesControllerProvider).value!.notices;
      expect(items.firstWhere((n) => n.id == '1').isRead, isFalse);
      expect(items.firstWhere((n) => n.id == '2').isRead, isTrue);
      expect(items.firstWhere((n) => n.id == '3').isRead, isFalse);
    });
  });
}

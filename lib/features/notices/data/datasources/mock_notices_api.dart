import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:notice_101/features/notices/data/models/notice_model.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';

class MockNoticesApi {
  MockNoticesApi();

  final List<NoticeModel> _notices = <NoticeModel>[];
  DateTime? _serverTime;
  bool _initialized = false;

  bool failNextLoad = false;
  bool failNextSave = false;

  DateTime get serverTime => _serverTime ?? DateTime.now();

  Future<void> ensureInitialized({
    Set<String> seededReadIds = const <String>{},
  }) async {
    if (_initialized) {
      _applySeed(seededReadIds);
      return;
    }
    final String raw = await rootBundle.loadString('assets/mock/notices.json');
    final Map<String, dynamic> json = jsonDecode(raw) as Map<String, dynamic>;
    final List<dynamic> items = json['notices'] as List<dynamic>;
    _serverTime = DateTime.now();
    _notices
      ..clear()
      ..addAll(
        items.map((dynamic item) {
          final Map<String, dynamic> map = item as Map<String, dynamic>;
          return NoticeModel.fromJson(map);
        }),
      );
    _initialized = true;
    _applySeed(seededReadIds);
  }

  void _applySeed(Set<String> seededReadIds) {
    if (seededReadIds.isEmpty) {
      return;
    }
    for (var i = 0; i < _notices.length; i++) {
      final NoticeModel notice = _notices[i];
      if (seededReadIds.contains(notice.id)) {
        _notices[i] = notice.copyWith(isRead: true);
      }
    }
  }

  List<NoticeModel> fetchNotices({NoticeFilter filter = NoticeFilter.all}) {
    // To test the empty state, comment out the next line and return <NoticeModel>[].
    final List<NoticeModel> source = List<NoticeModel>.from(_notices);
    final List<NoticeModel> filtered = filter == NoticeFilter.unread
        ? source.where((NoticeModel n) => !n.isRead).toList()
        : source;
    return filtered.map(_withResolvedTimestamp).toList();
  }

  NoticeModel _withResolvedTimestamp(NoticeModel notice) {
    return notice.copyWith(
      publishedAt: _resolvePublishedAt(notice).toIso8601String(),
    );
  }

  DateTime _resolvePublishedAt(NoticeModel notice) {
    final DateTime base = serverTime;
    final List<String> parts = notice.publishedAt.split(':');
    final int hour = int.parse(parts[0]);
    final int minute = int.parse(parts[1]);
    final int second = int.parse(parts[2]);
    final int index = _notices.indexWhere((NoticeModel n) => n.id == notice.id);
    final int dayOffset = switch (index) {
      0 => 0,
      1 => 0,
      2 => 0,
      3 => 1,
      4 => 1,
      5 => 2,
      6 => 2,
      7 => 3,
      8 => 4,
      9 => 5,
      10 => 6,
      _ => 7,
    };
    final DateTime day = DateTime(
      base.year,
      base.month,
      base.day,
    ).subtract(Duration(days: dayOffset));
    return DateTime(day.year, day.month, day.day, hour, minute, second);
  }

  void markRead(String id) {
    final int index = _notices.indexWhere((NoticeModel n) => n.id == id);
    if (index == -1) {
      throw StateError('Notice not found: $id');
    }
    _notices[index] = _notices[index].copyWith(isRead: true);
  }

  void markUnread(String id) {
    final int index = _notices.indexWhere((NoticeModel n) => n.id == id);
    if (index == -1) {
      throw StateError('Notice not found: $id');
    }
    _notices[index] = _notices[index].copyWith(isRead: false);
  }

  int markAllRead() {
    var count = 0;
    for (var i = 0; i < _notices.length; i++) {
      if (!_notices[i].isRead) {
        _notices[i] = _notices[i].copyWith(isRead: true);
        count++;
      }
    }
    return count;
  }

  Set<String> readIds() {
    return _notices
        .where((NoticeModel n) => n.isRead)
        .map((NoticeModel n) => n.id)
        .toSet();
  }
}

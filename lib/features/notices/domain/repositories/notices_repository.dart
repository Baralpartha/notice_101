import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';

abstract interface class NoticesRepository {
  Future<List<Notice>> fetchNotices({NoticeFilter filter = NoticeFilter.all});

  Future<void> markRead(String id);

  Future<int> markAllRead();

  Future<void> markUnread(String id);
}

import 'package:notice_101/features/notices/domain/entities/notice.dart';

/// Domain contract for reading and updating notices.
abstract interface class NoticesRepository {
  Future<List<Notice>> fetchNotices({bool unreadOnly = false});

  Future<void> markNoticeRead(String id);

  Future<int> markAllRead();
}

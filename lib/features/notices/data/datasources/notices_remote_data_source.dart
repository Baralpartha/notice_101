import 'package:notice_101/features/notices/data/models/notice_model.dart';

/// Remote source contract for the notices mock API.
abstract interface class NoticesRemoteDataSource {
  Future<List<NoticeModel>> fetchNotices({bool unreadOnly = false});

  Future<void> markNoticeRead(String id);

  Future<int> markAllRead();
}

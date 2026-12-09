import 'package:notice_101/features/notices/data/models/notice_model.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';

abstract interface class NoticesRemoteDataSource {
  Future<List<NoticeModel>> fetchNotices({
    NoticeFilter filter = NoticeFilter.all,
  });

  Future<void> markNoticeRead(String id);

  Future<int> markAllRead();
}

import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';
import 'package:notice_101/features/notices/domain/repositories/notices_repository.dart';

class GetNotices {
  const GetNotices(this._repository);

  final NoticesRepository _repository;

  Future<List<Notice>> call({NoticeFilter filter = NoticeFilter.all}) {
    return _repository.fetchNotices(filter: filter);
  }
}

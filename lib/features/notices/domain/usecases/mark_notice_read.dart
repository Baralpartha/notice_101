import 'package:notice_101/features/notices/domain/repositories/notices_repository.dart';

class MarkNoticeRead {
  const MarkNoticeRead(this._repository);

  final NoticesRepository _repository;

  Future<void> call(String id) {
    return _repository.markRead(id);
  }
}

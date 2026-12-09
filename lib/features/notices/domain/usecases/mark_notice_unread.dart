import 'package:notice_101/features/notices/domain/repositories/notices_repository.dart';

class MarkNoticeUnread {
  const MarkNoticeUnread(this._repository);

  final NoticesRepository _repository;

  Future<void> call(String id) {
    return _repository.markUnread(id);
  }
}

import 'package:notice_101/features/notices/domain/repositories/notices_repository.dart';

class MarkAllRead {
  const MarkAllRead(this._repository);

  final NoticesRepository _repository;

  Future<int> call() {
    return _repository.markAllRead();
  }
}

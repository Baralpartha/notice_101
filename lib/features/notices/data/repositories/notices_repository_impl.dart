import 'package:notice_101/features/notices/data/datasources/notices_local_data_source.dart';
import 'package:notice_101/features/notices/data/datasources/notices_remote_data_source.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/repositories/notices_repository.dart';

/// Data-layer implementation of [NoticesRepository]. Behavior is scaffolded here
/// and implemented in the notices feature task.
final class NoticesRepositoryImpl implements NoticesRepository {
  const NoticesRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  final NoticesRemoteDataSource remoteDataSource;
  final NoticesLocalDataSource localDataSource;

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) {
    throw UnimplementedError(
      'Notices fetching is implemented in the notices feature task.',
    );
  }

  @override
  Future<void> markNoticeRead(String id) {
    throw UnimplementedError(
      'Mark-as-read is implemented in the notices feature task.',
    );
  }

  @override
  Future<int> markAllRead() {
    throw UnimplementedError(
      'Mark-all-read is implemented in the notices feature task.',
    );
  }
}

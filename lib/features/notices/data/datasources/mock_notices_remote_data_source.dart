import 'package:notice_101/features/notices/data/datasources/notices_remote_data_source.dart';
import 'package:notice_101/features/notices/data/models/notice_model.dart';

/// Placeholder remote source. The Dio-backed mock API lands in the feature task.
final class MockNoticesRemoteDataSource implements NoticesRemoteDataSource {
  const MockNoticesRemoteDataSource();

  @override
  Future<List<NoticeModel>> fetchNotices({bool unreadOnly = false}) {
    throw UnimplementedError(
      'Mock notices API is implemented in the notices feature task.',
    );
  }

  @override
  Future<void> markNoticeRead(String id) {
    throw UnimplementedError(
      'Mock notices API is implemented in the notices feature task.',
    );
  }

  @override
  Future<int> markAllRead() {
    throw UnimplementedError(
      'Mock notices API is implemented in the notices feature task.',
    );
  }
}

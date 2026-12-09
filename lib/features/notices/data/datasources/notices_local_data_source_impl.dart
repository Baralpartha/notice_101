import 'package:notice_101/features/notices/data/datasources/notices_local_data_source.dart';

/// Placeholder local source. SharedPreferences persistence lands in the feature
/// task.
final class NoticesLocalDataSourceImpl implements NoticesLocalDataSource {
  const NoticesLocalDataSourceImpl();

  @override
  Future<Set<String>> readNoticeIds() {
    throw UnimplementedError(
      'Local read-state storage is implemented in the notices feature task.',
    );
  }

  @override
  Future<void> saveReadNoticeIds(Set<String> ids) {
    throw UnimplementedError(
      'Local read-state storage is implemented in the notices feature task.',
    );
  }
}

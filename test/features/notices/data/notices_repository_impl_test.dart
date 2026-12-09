import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/data/datasources/mock_notices_api.dart';
import 'package:notice_101/features/notices/data/datasources/notices_local_data_source.dart';
import 'package:notice_101/features/notices/data/datasources/notices_remote_data_source.dart';
import 'package:notice_101/features/notices/data/models/notice_model.dart';
import 'package:notice_101/features/notices/data/repositories/notices_repository_impl.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';

class _FakeLocal implements NoticesLocalDataSource {
  Set<String> ids = <String>{};
  @override
  Future<Set<String>> readNoticeIds() async => {...ids};
  @override
  Future<void> saveReadNoticeIds(Set<String> ids) async {
    this.ids = {...ids};
  }
}

class _FakeRemote implements NoticesRemoteDataSource {
  _FakeRemote(this.api);
  final MockNoticesApi api;
  bool failRead = false;
  bool failAll = false;
  @override
  Future<List<NoticeModel>> fetchNotices({
    NoticeFilter filter = NoticeFilter.all,
  }) async {
    return api.fetchNotices(filter: filter);
  }

  @override
  Future<void> markNoticeRead(String id) async {
    if (failRead)
      throw DioException(
        requestOptions: RequestOptions(path: '/notices/$id/read'),
        type: DioExceptionType.badResponse,
      );
    api.markRead(id);
  }

  @override
  Future<int> markAllRead() async {
    if (failAll)
      throw DioException(
        requestOptions: RequestOptions(path: '/notices/read-all'),
        type: DioExceptionType.badResponse,
      );
    return api.markAllRead();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('NoticesRepositoryImpl', () {
    test('merges local read ids and persists them', () async {
      final api = MockNoticesApi();
      await api.ensureInitialized(seededReadIds: {'n_001'});
      final local = _FakeLocal()..ids = {'n_003'};
      final repo = NoticesRepositoryImpl(
        remoteDataSource: _FakeRemote(api),
        localDataSource: local,
        api: api,
      );
      final notices = await repo.fetchNotices();
      expect(notices.firstWhere((n) => n.id == 'n_001').isRead, isTrue);
      expect(notices.firstWhere((n) => n.id == 'n_003').isRead, isTrue);
      expect(local.ids.contains('n_001'), isTrue);
      expect(local.ids.contains('n_003'), isTrue);
    });

    test('markRead persists id locally', () async {
      final api = MockNoticesApi();
      await api.ensureInitialized();
      final local = _FakeLocal();
      final repo = NoticesRepositoryImpl(
        remoteDataSource: _FakeRemote(api),
        localDataSource: local,
        api: api,
      );
      await repo.markRead('n_001');
      expect(local.ids.contains('n_001'), isTrue);
    });
  });
}

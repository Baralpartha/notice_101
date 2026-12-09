import 'package:dio/dio.dart';
import 'package:notice_101/core/errors/app_failure.dart';
import 'package:notice_101/features/notices/data/datasources/mock_notices_api.dart';
import 'package:notice_101/features/notices/data/datasources/notices_local_data_source.dart';
import 'package:notice_101/features/notices/data/datasources/notices_remote_data_source.dart';
import 'package:notice_101/features/notices/data/models/notice_model.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';
import 'package:notice_101/features/notices/domain/repositories/notices_repository.dart';

class NoticesRepositoryImpl implements NoticesRepository {
  NoticesRepositoryImpl({
    required NoticesRemoteDataSource remoteDataSource,
    required NoticesLocalDataSource localDataSource,
    required MockNoticesApi api,
  }) : _remoteDataSource = remoteDataSource,
       _localDataSource = localDataSource,
       _api = api;

  final NoticesRemoteDataSource _remoteDataSource;
  final NoticesLocalDataSource _localDataSource;
  final MockNoticesApi _api;

  @override
  Future<List<Notice>> fetchNotices({
    NoticeFilter filter = NoticeFilter.all,
  }) async {
    try {
      final Set<String> localReadIds = await _localDataSource.readNoticeIds();
      await _api.ensureInitialized(seededReadIds: localReadIds);
      final models = await _remoteDataSource.fetchNotices(filter: filter);
      final Set<String> mergedReadIds = <String>{
        ...localReadIds,
        ..._api.readIds(),
      };
      await _localDataSource.saveReadNoticeIds(mergedReadIds);
      return models
          .map(
            (model) => model.toEntity(
              publishedAt: DateTime.parse(model.publishedAt),
              isRead: mergedReadIds.contains(model.id) || model.isRead,
            ),
          )
          .toList();
    } on DioException catch (e) {
      throw _mapDioException(e);
    }
  }

  @override
  Future<void> markRead(String id) async {
    try {
      await _remoteDataSource.markNoticeRead(id);
      final Set<String> ids = await _localDataSource.readNoticeIds();
      ids.add(id);
      await _localDataSource.saveReadNoticeIds(ids);
    } on DioException catch (e) {
      throw _mapDioException(e);
    }
  }

  @override
  Future<int> markAllRead() async {
    try {
      final int updated = await _remoteDataSource.markAllRead();
      await _localDataSource.saveReadNoticeIds(_api.readIds());
      return updated;
    } on DioException catch (e) {
      throw _mapDioException(e);
    }
  }

  @override
  Future<void> markUnread(String id) async {
    _api.markUnread(id);
    final Set<String> ids = await _localDataSource.readNoticeIds();
    ids.remove(id);
    await _localDataSource.saveReadNoticeIds(ids);
  }

  AppFailure _mapDioException(DioException e) {
    if (e.type == DioExceptionType.connectionError ||
        e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.sendTimeout ||
        e.type == DioExceptionType.unknown) {
      return const NetworkFailure();
    }
    return const ServerFailure();
  }
}

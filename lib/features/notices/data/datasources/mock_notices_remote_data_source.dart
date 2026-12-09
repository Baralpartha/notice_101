import 'package:dio/dio.dart';
import 'package:notice_101/features/notices/data/datasources/notices_remote_data_source.dart';
import 'package:notice_101/features/notices/data/models/notice_model.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';

class MockNoticesRemoteDataSource implements NoticesRemoteDataSource {
  MockNoticesRemoteDataSource(this._dio);

  final Dio _dio;

  @override
  Future<List<NoticeModel>> fetchNotices({
    NoticeFilter filter = NoticeFilter.all,
  }) async {
    final Response<dynamic> response = await _dio.get<dynamic>(
      '/notices',
      queryParameters: filter == NoticeFilter.unread
          ? <String, dynamic>{'filter': 'unread'}
          : null,
    );
    final Map<String, dynamic> data = response.data as Map<String, dynamic>;
    final List<dynamic> notices = data['notices'] as List<dynamic>;
    return notices
        .map(
          (dynamic item) => NoticeModel.fromJson(item as Map<String, dynamic>),
        )
        .toList();
  }

  @override
  Future<void> markNoticeRead(String id) async {
    await _dio.post<dynamic>('/notices/$id/read');
  }

  @override
  Future<int> markAllRead() async {
    final Response<dynamic> response = await _dio.post<dynamic>(
      '/notices/read-all',
    );
    final Map<String, dynamic> data = response.data as Map<String, dynamic>;
    return data['updated'] as int;
  }
}

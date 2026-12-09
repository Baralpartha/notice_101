import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:notice_101/core/constants/app_constants.dart';
import 'package:notice_101/features/notices/data/datasources/mock_notices_api.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';

class MockNoticesHttpAdapter implements HttpClientAdapter {
  MockNoticesHttpAdapter(this._api);

  final MockNoticesApi _api;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    await Future<void>.delayed(AppConstants.mockApiDelay);

    final String path = options.uri.path;
    final String method = options.method.toUpperCase();

    if (method == 'GET' && path == '/notices') {
      if (_api.failNextLoad) {
        _api.failNextLoad = false;
        return _error(500, 'Simulated load failure');
      }
      final String? filterParam = options.uri.queryParameters['filter'];
      final NoticeFilter filter = filterParam == 'unread'
          ? NoticeFilter.unread
          : NoticeFilter.all;
      final notices = _api.fetchNotices(filter: filter);
      return _json(200, <String, dynamic>{
        'server_time': _api.serverTime.toIso8601String(),
        'notices': notices.map((n) => n.toJson()).toList(),
      });
    }

    final RegExp readMatch = RegExp(r'^/notices/([^/]+)/read$');
    final RegExpMatch? match = readMatch.firstMatch(path);
    if (method == 'POST' && match != null) {
      if (_api.failNextSave) {
        _api.failNextSave = false;
        return _error(500, 'Simulated save failure');
      }
      final String id = match.group(1)!;
      _api.markRead(id);
      return _json(200, <String, dynamic>{'id': id, 'is_read': true});
    }

    if (method == 'POST' && path == '/notices/read-all') {
      if (_api.failNextSave) {
        _api.failNextSave = false;
        return _error(500, 'Simulated save failure');
      }
      final int updated = _api.markAllRead();
      return _json(200, <String, dynamic>{'updated': updated});
    }

    return _error(404, 'Not found');
  }

  ResponseBody _json(int statusCode, Map<String, dynamic> data) {
    return ResponseBody.fromString(
      jsonEncode(data),
      statusCode,
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>[Headers.jsonContentType],
      },
    );
  }

  ResponseBody _error(int statusCode, String message) {
    return ResponseBody.fromString(
      jsonEncode(<String, dynamic>{'error': message}),
      statusCode,
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>[Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

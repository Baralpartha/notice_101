import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_101/app.dart';
import 'package:notice_101/core/localization/app_localization.dart';
import 'package:notice_101/features/notices/data/datasources/mock_notices_api.dart';
import 'package:notice_101/features/notices/data/datasources/mock_notices_http_adapter.dart';
import 'package:notice_101/features/notices/data/datasources/mock_notices_remote_data_source.dart';
import 'package:notice_101/features/notices/data/datasources/notices_local_data_source.dart';
import 'package:notice_101/features/notices/data/debug/mock_notices_debug_controls.dart';
import 'package:notice_101/features/notices/data/repositories/notices_repository_impl.dart';
import 'package:notice_101/features/notices/presentation/providers/notices_debug_controls.dart';
import 'package:notice_101/features/notices/presentation/providers/notices_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final MockNoticesApi api = MockNoticesApi();
  await api.ensureInitialized(
    seededReadIds:
        prefs.getStringList('notice_read_ids')?.toSet() ?? <String>{},
  );

  final Dio dio = Dio(BaseOptions(baseUrl: 'https://mock.notice101.local'));
  dio.httpClientAdapter = MockNoticesHttpAdapter(api);

  final NoticesRepositoryImpl repository = NoticesRepositoryImpl(
    remoteDataSource: MockNoticesRemoteDataSource(dio),
    localDataSource: NoticesLocalDataSourceImpl(prefs),
    api: api,
  );

  runApp(
    ProviderScope(
      overrides: [
        noticesRepositoryProvider.overrideWithValue(repository),
        noticesDebugControlsProvider.overrideWithValue(
          MockNoticesDebugControls(api),
        ),
      ],
      child: EasyLocalization(
        supportedLocales: AppLocalization.supportedLocales,
        path: AppLocalization.path,
        fallbackLocale: AppLocalization.fallbackLocale,
        child: const NoticeApp(),
      ),
    ),
  );
}

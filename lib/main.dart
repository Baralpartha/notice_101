import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_101/app.dart';
import 'package:notice_101/core/localization/app_localization.dart';
import 'package:notice_101/features/notices/data/datasources/mock_notices_remote_data_source.dart';
import 'package:notice_101/features/notices/data/datasources/notices_local_data_source_impl.dart';
import 'package:notice_101/features/notices/data/repositories/notices_repository_impl.dart';
import 'package:notice_101/features/notices/presentation/providers/notices_providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  runApp(
    ProviderScope(
      overrides: [
        noticesRepositoryProvider.overrideWith(
          (ref) => const NoticesRepositoryImpl(
            remoteDataSource: MockNoticesRemoteDataSource(),
            localDataSource: NoticesLocalDataSourceImpl(),
          ),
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

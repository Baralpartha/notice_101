import 'package:notice_101/features/notices/domain/repositories/notices_repository.dart';
import 'package:notice_101/features/notices/domain/usecases/get_notices.dart';
import 'package:notice_101/features/notices/domain/usecases/mark_all_read.dart';
import 'package:notice_101/features/notices/domain/usecases/mark_notice_read.dart';
import 'package:notice_101/features/notices/domain/usecases/mark_notice_unread.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notices_providers.g.dart';

@riverpod
NoticesRepository noticesRepository(Ref ref) {
  throw UnimplementedError(
    'Override noticesRepositoryProvider in the composition root.',
  );
}

@riverpod
GetNotices getNotices(Ref ref) {
  return GetNotices(ref.watch(noticesRepositoryProvider));
}

@riverpod
MarkNoticeRead markNoticeRead(Ref ref) {
  return MarkNoticeRead(ref.watch(noticesRepositoryProvider));
}

@riverpod
MarkAllRead markAllRead(Ref ref) {
  return MarkAllRead(ref.watch(noticesRepositoryProvider));
}

@riverpod
MarkNoticeUnread markNoticeUnread(Ref ref) {
  return MarkNoticeUnread(ref.watch(noticesRepositoryProvider));
}

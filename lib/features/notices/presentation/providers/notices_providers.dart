import 'package:notice_101/features/notices/domain/repositories/notices_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notices_providers.g.dart';

/// The active list filter.
enum NoticesFilter { all, unread }

@riverpod
class NoticesFilterController extends _$NoticesFilterController {
  @override
  NoticesFilter build() => NoticesFilter.all;

  void select(NoticesFilter filter) {
    if (state != filter) {
      state = filter;
    }
  }
}

/// Domain-facing repository handle. The composition root overrides this with the
/// data-layer implementation.
@riverpod
NoticesRepository noticesRepository(Ref ref) {
  throw UnimplementedError(
    'Override noticesRepositoryProvider in the composition root.',
  );
}

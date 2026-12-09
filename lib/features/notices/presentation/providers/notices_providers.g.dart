// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(NoticesFilterController)
final noticesFilterControllerProvider = NoticesFilterControllerProvider._();

final class NoticesFilterControllerProvider
    extends $NotifierProvider<NoticesFilterController, NoticesFilter> {
  NoticesFilterControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesFilterControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesFilterControllerHash();

  @$internal
  @override
  NoticesFilterController create() => NoticesFilterController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticesFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticesFilter>(value),
    );
  }
}

String _$noticesFilterControllerHash() =>
    r'dc2f45f653157dc98404cfb98426702f004f27e8';

abstract class _$NoticesFilterController extends $Notifier<NoticesFilter> {
  NoticesFilter build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<NoticesFilter, NoticesFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticesFilter, NoticesFilter>,
              NoticesFilter,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// Domain-facing repository handle. The composition root overrides this with the
/// data-layer implementation.

@ProviderFor(noticesRepository)
final noticesRepositoryProvider = NoticesRepositoryProvider._();

/// Domain-facing repository handle. The composition root overrides this with the
/// data-layer implementation.

final class NoticesRepositoryProvider
    extends
        $FunctionalProvider<
          NoticesRepository,
          NoticesRepository,
          NoticesRepository
        >
    with $Provider<NoticesRepository> {
  /// Domain-facing repository handle. The composition root overrides this with the
  /// data-layer implementation.
  NoticesRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesRepositoryHash();

  @$internal
  @override
  $ProviderElement<NoticesRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NoticesRepository create(Ref ref) {
    return noticesRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticesRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticesRepository>(value),
    );
  }
}

String _$noticesRepositoryHash() => r'5ec7dbc7e8baebf5f80fe6649b2670610d417469';

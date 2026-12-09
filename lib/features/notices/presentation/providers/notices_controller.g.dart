// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(NoticesController)
final noticesControllerProvider = NoticesControllerProvider._();

final class NoticesControllerProvider
    extends $AsyncNotifierProvider<NoticesController, NoticesState> {
  NoticesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesControllerHash();

  @$internal
  @override
  NoticesController create() => NoticesController();
}

String _$noticesControllerHash() => r'c8f5e06e935ba1e5501878dbd1c39a800c4941e1';

abstract class _$NoticesController extends $AsyncNotifier<NoticesState> {
  FutureOr<NoticesState> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<NoticesState>, NoticesState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<NoticesState>, NoticesState>,
              AsyncValue<NoticesState>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

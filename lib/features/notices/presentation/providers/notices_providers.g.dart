// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(noticesRepository)
final noticesRepositoryProvider = NoticesRepositoryProvider._();

final class NoticesRepositoryProvider
    extends
        $FunctionalProvider<
          NoticesRepository,
          NoticesRepository,
          NoticesRepository
        >
    with $Provider<NoticesRepository> {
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

@ProviderFor(getNotices)
final getNoticesProvider = GetNoticesProvider._();

final class GetNoticesProvider
    extends $FunctionalProvider<GetNotices, GetNotices, GetNotices>
    with $Provider<GetNotices> {
  GetNoticesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getNoticesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getNoticesHash();

  @$internal
  @override
  $ProviderElement<GetNotices> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetNotices create(Ref ref) {
    return getNotices(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetNotices value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetNotices>(value),
    );
  }
}

String _$getNoticesHash() => r'f003f5326283458e0f27d2ae2b6f6baa74ee78f6';

@ProviderFor(markNoticeRead)
final markNoticeReadProvider = MarkNoticeReadProvider._();

final class MarkNoticeReadProvider
    extends $FunctionalProvider<MarkNoticeRead, MarkNoticeRead, MarkNoticeRead>
    with $Provider<MarkNoticeRead> {
  MarkNoticeReadProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'markNoticeReadProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$markNoticeReadHash();

  @$internal
  @override
  $ProviderElement<MarkNoticeRead> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MarkNoticeRead create(Ref ref) {
    return markNoticeRead(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MarkNoticeRead value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MarkNoticeRead>(value),
    );
  }
}

String _$markNoticeReadHash() => r'c607b3db4fb606c4cd35c65e23353c3298d08b06';

@ProviderFor(markAllRead)
final markAllReadProvider = MarkAllReadProvider._();

final class MarkAllReadProvider
    extends $FunctionalProvider<MarkAllRead, MarkAllRead, MarkAllRead>
    with $Provider<MarkAllRead> {
  MarkAllReadProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'markAllReadProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$markAllReadHash();

  @$internal
  @override
  $ProviderElement<MarkAllRead> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MarkAllRead create(Ref ref) {
    return markAllRead(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MarkAllRead value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MarkAllRead>(value),
    );
  }
}

String _$markAllReadHash() => r'acb2b4cf1c5b9e1e4b538d243177bf88644bf6e8';

@ProviderFor(markNoticeUnread)
final markNoticeUnreadProvider = MarkNoticeUnreadProvider._();

final class MarkNoticeUnreadProvider
    extends
        $FunctionalProvider<
          MarkNoticeUnread,
          MarkNoticeUnread,
          MarkNoticeUnread
        >
    with $Provider<MarkNoticeUnread> {
  MarkNoticeUnreadProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'markNoticeUnreadProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$markNoticeUnreadHash();

  @$internal
  @override
  $ProviderElement<MarkNoticeUnread> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MarkNoticeUnread create(Ref ref) {
    return markNoticeUnread(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MarkNoticeUnread value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MarkNoticeUnread>(value),
    );
  }
}

String _$markNoticeUnreadHash() => r'3a0292dff1e70945897d08466a1670c6df53f47e';

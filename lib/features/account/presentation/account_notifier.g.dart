// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(watchAccount)
final watchAccountProvider = WatchAccountProvider._();

final class WatchAccountProvider
    extends
        $FunctionalProvider<
          WatchAccountUseCase,
          WatchAccountUseCase,
          WatchAccountUseCase
        >
    with $Provider<WatchAccountUseCase> {
  WatchAccountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'watchAccountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$watchAccountHash();

  @$internal
  @override
  $ProviderElement<WatchAccountUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  WatchAccountUseCase create(Ref ref) {
    return watchAccount(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WatchAccountUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WatchAccountUseCase>(value),
    );
  }
}

String _$watchAccountHash() => r'8a0225a6a0eb42f8d9c3dbcc382839848bf74eeb';

@ProviderFor(signOutAccount)
final signOutAccountProvider = SignOutAccountProvider._();

final class SignOutAccountProvider
    extends
        $FunctionalProvider<
          SignOutAccountUseCase,
          SignOutAccountUseCase,
          SignOutAccountUseCase
        >
    with $Provider<SignOutAccountUseCase> {
  SignOutAccountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'signOutAccountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$signOutAccountHash();

  @$internal
  @override
  $ProviderElement<SignOutAccountUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SignOutAccountUseCase create(Ref ref) {
    return signOutAccount(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SignOutAccountUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SignOutAccountUseCase>(value),
    );
  }
}

String _$signOutAccountHash() => r'ba51e9003efeff370da49bb36d39fbe39a93e84f';

@ProviderFor(retryAccountSync)
final retryAccountSyncProvider = RetryAccountSyncProvider._();

final class RetryAccountSyncProvider
    extends
        $FunctionalProvider<
          RetryAccountSyncUseCase,
          RetryAccountSyncUseCase,
          RetryAccountSyncUseCase
        >
    with $Provider<RetryAccountSyncUseCase> {
  RetryAccountSyncProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'retryAccountSyncProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$retryAccountSyncHash();

  @$internal
  @override
  $ProviderElement<RetryAccountSyncUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  RetryAccountSyncUseCase create(Ref ref) {
    return retryAccountSync(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RetryAccountSyncUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RetryAccountSyncUseCase>(value),
    );
  }
}

String _$retryAccountSyncHash() => r'091e73a789f8e2a59ae1a448791e74cfe1d724f5';

@ProviderFor(Account)
final accountProvider = AccountProvider._();

final class AccountProvider
    extends $StreamNotifierProvider<Account, AccountProfile> {
  AccountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'accountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$accountHash();

  @$internal
  @override
  Account create() => Account();
}

String _$accountHash() => r'9e199f2e389e35df9ea650bcd6cac09e510c3000';

abstract class _$Account extends $StreamNotifier<AccountProfile> {
  Stream<AccountProfile> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<AccountProfile>, AccountProfile>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AccountProfile>, AccountProfile>,
              AsyncValue<AccountProfile>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

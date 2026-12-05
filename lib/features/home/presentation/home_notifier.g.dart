// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(watchHomeUseCase)
final watchHomeUseCaseProvider = WatchHomeUseCaseProvider._();

final class WatchHomeUseCaseProvider
    extends
        $FunctionalProvider<
          WatchHomeUseCase,
          WatchHomeUseCase,
          WatchHomeUseCase
        >
    with $Provider<WatchHomeUseCase> {
  WatchHomeUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'watchHomeUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$watchHomeUseCaseHash();

  @$internal
  @override
  $ProviderElement<WatchHomeUseCase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  WatchHomeUseCase create(Ref ref) {
    return watchHomeUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WatchHomeUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WatchHomeUseCase>(value),
    );
  }
}

String _$watchHomeUseCaseHash() => r'c4426902995fdb59bc7dac2361d8c7d074ac6ddf';

@ProviderFor(markReadingUseCase)
final markReadingUseCaseProvider = MarkReadingUseCaseProvider._();

final class MarkReadingUseCaseProvider
    extends
        $FunctionalProvider<
          MarkReadingUseCase,
          MarkReadingUseCase,
          MarkReadingUseCase
        >
    with $Provider<MarkReadingUseCase> {
  MarkReadingUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'markReadingUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$markReadingUseCaseHash();

  @$internal
  @override
  $ProviderElement<MarkReadingUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MarkReadingUseCase create(Ref ref) {
    return markReadingUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MarkReadingUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MarkReadingUseCase>(value),
    );
  }
}

String _$markReadingUseCaseHash() =>
    r'ec1ebf532cab6fcfe1d10a022c7a154abee149ac';

@ProviderFor(Home)
final homeProvider = HomeProvider._();

final class HomeProvider extends $StreamNotifierProvider<Home, HomeState> {
  HomeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeHash();

  @$internal
  @override
  Home create() => Home();
}

String _$homeHash() => r'da41aff3b16f8c7e5b5fe0e321c6234ac10ddd0f';

abstract class _$Home extends $StreamNotifier<HomeState> {
  Stream<HomeState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<HomeState>, HomeState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<HomeState>, HomeState>,
              AsyncValue<HomeState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

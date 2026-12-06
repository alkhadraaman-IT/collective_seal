// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stats_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(watchStatsUseCase)
final watchStatsUseCaseProvider = WatchStatsUseCaseProvider._();

final class WatchStatsUseCaseProvider
    extends
        $FunctionalProvider<
          WatchStatsUseCase,
          WatchStatsUseCase,
          WatchStatsUseCase
        >
    with $Provider<WatchStatsUseCase> {
  WatchStatsUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'watchStatsUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$watchStatsUseCaseHash();

  @$internal
  @override
  $ProviderElement<WatchStatsUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  WatchStatsUseCase create(Ref ref) {
    return watchStatsUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WatchStatsUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WatchStatsUseCase>(value),
    );
  }
}

String _$watchStatsUseCaseHash() => r'39fc2c1cebf12fce5ca28a92bccec267845c5e3f';

@ProviderFor(Stats)
final statsProvider = StatsProvider._();

final class StatsProvider extends $StreamNotifierProvider<Stats, StatsState> {
  StatsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'statsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$statsHash();

  @$internal
  @override
  Stats create() => Stats();
}

String _$statsHash() => r'cf22285a3e0e5108965cbaef3a5cdcfef027616f';

abstract class _$Stats extends $StreamNotifier<StatsState> {
  Stream<StatsState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<StatsState>, StatsState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<StatsState>, StatsState>,
              AsyncValue<StatsState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

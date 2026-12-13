// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'theme_mode_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(initialThemePreference)
final initialThemePreferenceProvider = InitialThemePreferenceProvider._();

final class InitialThemePreferenceProvider
    extends
        $FunctionalProvider<ThemePreference, ThemePreference, ThemePreference>
    with $Provider<ThemePreference> {
  InitialThemePreferenceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'initialThemePreferenceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$initialThemePreferenceHash();

  @$internal
  @override
  $ProviderElement<ThemePreference> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ThemePreference create(Ref ref) {
    return initialThemePreference(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ThemePreference value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ThemePreference>(value),
    );
  }
}

String _$initialThemePreferenceHash() =>
    r'e571e2d7e069215786dcb5e2a1aa66c4bd6b416e';

@ProviderFor(saveThemePreference)
final saveThemePreferenceProvider = SaveThemePreferenceProvider._();

final class SaveThemePreferenceProvider
    extends
        $FunctionalProvider<
          SaveThemePreference,
          SaveThemePreference,
          SaveThemePreference
        >
    with $Provider<SaveThemePreference> {
  SaveThemePreferenceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saveThemePreferenceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saveThemePreferenceHash();

  @$internal
  @override
  $ProviderElement<SaveThemePreference> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SaveThemePreference create(Ref ref) {
    return saveThemePreference(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SaveThemePreference value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SaveThemePreference>(value),
    );
  }
}

String _$saveThemePreferenceHash() =>
    r'744ad0bbc0572209e013f9a284a681264e15ef3d';

@ProviderFor(AppThemeMode)
final appThemeModeProvider = AppThemeModeProvider._();

final class AppThemeModeProvider
    extends $NotifierProvider<AppThemeMode, ThemeModeState> {
  AppThemeModeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appThemeModeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appThemeModeHash();

  @$internal
  @override
  AppThemeMode create() => AppThemeMode();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ThemeModeState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ThemeModeState>(value),
    );
  }
}

String _$appThemeModeHash() => r'de679f721fa732b0971833fd1b730fbfcdafc61a';

abstract class _$AppThemeMode extends $Notifier<ThemeModeState> {
  ThemeModeState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ThemeModeState, ThemeModeState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ThemeModeState, ThemeModeState>,
              ThemeModeState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

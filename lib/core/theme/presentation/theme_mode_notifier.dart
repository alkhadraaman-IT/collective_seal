import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../di/injection_container.dart';
import '../../utils/app_logger.dart';
import '../domain/theme_preference.dart';

part 'theme_mode_notifier.g.dart';

typedef ThemeModeState = ({ThemeMode mode, bool saving});

@Riverpod(keepAlive: true)
ThemePreference initialThemePreference(Ref ref) => ThemePreference.system;

@Riverpod(keepAlive: true)
SaveThemePreference saveThemePreference(Ref ref) => services();

@Riverpod(keepAlive: true)
class AppThemeMode extends _$AppThemeMode {
  @override
  ThemeModeState build() {
    final preference = ref.watch(initialThemePreferenceProvider);
    final mode = switch (preference) {
      ThemePreference.light => ThemeMode.light,
      ThemePreference.dark => ThemeMode.dark,
      ThemePreference.system => ThemeMode.system,
    };
    AppLogger.log('AppThemeMode: initialized to ${mode.name}');
    return (mode: mode, saving: false);
  }

  Future<void> selectMode(ThemeMode mode) async {
    final previous = state;
    if (previous.saving || previous.mode == mode) return;

    final preference = switch (mode) {
      ThemeMode.light => ThemePreference.light,
      ThemeMode.dark => ThemePreference.dark,
      ThemeMode.system => ThemePreference.system,
    };
    state = (mode: mode, saving: true);
    AppLogger.log('AppThemeMode: saving ${mode.name}');
    try {
      final result = await ref.read(saveThemePreferenceProvider)(preference);
      result.fold((failure) => throw failure, (_) {
        if (ref.mounted) state = (mode: mode, saving: false);
        AppLogger.log('AppThemeMode: saved ${mode.name}');
      });
    } finally {
      if (ref.mounted && state.saving) {
        state = previous;
        AppLogger.log('AppThemeMode: retained ${previous.mode.name}');
      }
    }
  }
}

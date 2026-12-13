import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppTheme {
  static ThemeData light() => _build(AppColors.light, Brightness.light);

  static ThemeData dark() => _build(AppColors.dark, Brightness.dark);

  static ThemeData _build(AppColors colors, Brightness brightness) {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.light.primary,
      brightness: brightness,
      primary: colors.primary,
      onPrimary: colors.onPrimary,
      surface: colors.surface,
      onSurface: colors.ink,
    );
    final isDark = brightness == Brightness.dark;
    return ThemeData(
      colorScheme: isDark
          ? scheme.copyWith(
              primaryContainer: colors.selected,
              onPrimaryContainer: colors.primary,
              secondary: colors.gold,
              onSecondary: colors.onPrimary,
              secondaryContainer: colors.control,
              onSecondaryContainer: colors.ink,
              surfaceContainerLow: colors.surface,
              surfaceContainer: colors.control,
              surfaceContainerHigh: colors.control,
              surfaceContainerHighest: colors.selected,
              onSurfaceVariant: colors.muted,
              outline: colors.outline,
              outlineVariant: colors.outline.withValues(alpha: .6),
              error: colors.accountSignOut,
              onError: colors.onPrimary,
            )
          : scheme,
      extensions: [colors],
      scaffoldBackgroundColor: colors.background,
      fontFamily: 'Cairo',
    );
  }
}

import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppTheme {
  static ThemeData light() {
    const colors = AppColors();
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: colors.primary,
        primary: colors.primary,
        onPrimary: colors.surface,
        surface: colors.surface,
        onSurface: colors.ink,
      ),
      extensions: const [colors],
      scaffoldBackgroundColor: colors.background,
      fontFamily: 'Cairo',
    );
  }
}

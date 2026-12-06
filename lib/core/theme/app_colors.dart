import 'package:flutter/material.dart';

class AppColors extends ThemeExtension<AppColors> {
  const AppColors();

  Color get primary => const Color(0xFF0D3D5C);
  Color get gold => const Color(0xFFC9A961);
  Color get background => const Color(0xFFF5F7FA);
  Color get surface => const Color(0xFFFFFFFF);
  Color get ink => const Color(0xFF1A2B3C);
  Color get muted => const Color(0xFF596979);
  Color get placeholder => const Color(0xFF6B7280);
  Color get outline => const Color(0xFFE2E8ED);
  Color get control => const Color(0xFFEDF2F7);
  Color get selected => const Color(0xFFE7F2FF);
  Color get shadow => primary.withValues(alpha: .08);
  Color get accountSignOut => const Color(0xFFB23A48);
  Color get readingDone => const Color(0xFF4A7C59);
  Color get readingDoneSurface => const Color(0xFFEDF5EF);
  Color get readingDoneInk => const Color(0xFF284B33);
  Color get readingDueSurface => const Color(0xFFFDF3E7);
  Color get readingDueInk => const Color(0xFF7C4511);
  Color get readingHelpOutline => const Color(0xFFD68C45);
  Color get homeGoldTint => const Color(0xFFFAF5E8);
  Color get statsChartBlue => const Color(0xFF1E5A80);

  @override
  AppColors copyWith() => this;

  @override
  AppColors lerp(covariant AppColors? other, double t) => this;
}

extension AppColorsContext on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}

import 'package:flutter/material.dart';

final class AppColors extends ThemeExtension<AppColors> {
  const AppColors._({
    required this.primary,
    required this.onPrimary,
    required this.gold,
    required this.background,
    required this.surface,
    required this.header,
    required this.onHeader,
    required this.ink,
    required this.muted,
    required this.placeholder,
    required this.outline,
    required this.control,
    required this.selected,
    required this.shadow,
    required this.accountSignOut,
    required this.readingDone,
    required this.onReadingDone,
    required this.readingDoneSurface,
    required this.readingDoneInk,
    required this.readingDueSurface,
    required this.readingDueInk,
    required this.readingHelpOutline,
    required this.homeGoldTint,
    required this.statsChartNavy,
    required this.statsChartBlue,
    required this.statsChartQuiet,
    required this.statsSilver,
  });

  static const light = AppColors._(
    primary: Color(0xFF0D3D5C),
    onPrimary: Color(0xFFFFFFFF),
    gold: Color(0xFFC9A961),
    background: Color(0xFFF5F7FA),
    surface: Color(0xFFFFFFFF),
    header: Color(0xFF0D3D5C),
    onHeader: Color(0xFFFFFFFF),
    ink: Color(0xFF1A2B3C),
    muted: Color(0xFF596979),
    placeholder: Color(0xFF6B7280),
    outline: Color(0xFFE2E8ED),
    control: Color(0xFFEDF2F7),
    selected: Color(0xFFE7F2FF),
    shadow: Color.from(
      alpha: .08,
      red: 13 / 255,
      green: 61 / 255,
      blue: 92 / 255,
    ),
    accountSignOut: Color(0xFFB23A48),
    readingDone: Color(0xFF4A7C59),
    onReadingDone: Color(0xFFFFFFFF),
    readingDoneSurface: Color(0xFFEDF5EF),
    readingDoneInk: Color(0xFF284B33),
    readingDueSurface: Color(0xFFFDF3E7),
    readingDueInk: Color(0xFF7C4511),
    readingHelpOutline: Color(0xFFD68C45),
    homeGoldTint: Color(0xFFFAF5E8),
    statsChartNavy: Color(0xFF0D3D5C),
    statsChartBlue: Color(0xFF1E5A80),
    statsChartQuiet: Color(0xFFE7F2FF),
    statsSilver: Color(0xFF0D3D5C),
  );

  static const dark = AppColors._(
    primary: Color(0xFFC9A961),
    onPrimary: Color(0xFF0A192F),
    gold: Color(0xFFC9A961),
    background: Color(0xFF0A192F),
    surface: Color(0xFF112240),
    header: Color(0xFF152B49),
    onHeader: Color(0xFFE2E8F0),
    ink: Color(0xFFE2E8F0),
    muted: Color(0xFFA9B8CD),
    placeholder: Color(0xFF9DAEC5),
    outline: Color(0xFF60728B),
    control: Color(0xFF1C3150),
    selected: Color(0xFF243854),
    shadow: Color(0x66000000),
    accountSignOut: Color(0xFFFF9BA7),
    readingDone: Color(0xFF89C7A0),
    onReadingDone: Color(0xFF10251D),
    readingDoneSurface: Color(0xFF19372D),
    readingDoneInk: Color(0xFFA9E0BA),
    readingDueSurface: Color(0xFF3B2E26),
    readingDueInk: Color(0xFFF1C494),
    readingHelpOutline: Color(0xFFD9A272),
    homeGoldTint: Color(0xFF322C25),
    statsChartNavy: Color(0xFF618DBA),
    statsChartBlue: Color(0xFF82B6DB),
    statsChartQuiet: Color(0xFF55708F),
    statsSilver: Color(0xFFE2E8F0),
  );

  final Color primary;
  final Color onPrimary;
  final Color gold;
  final Color background;
  final Color surface;
  final Color header;
  final Color onHeader;
  final Color ink;
  final Color muted;
  final Color placeholder;
  final Color outline;
  final Color control;
  final Color selected;
  final Color shadow;
  final Color accountSignOut;
  final Color readingDone;
  final Color onReadingDone;
  final Color readingDoneSurface;
  final Color readingDoneInk;
  final Color readingDueSurface;
  final Color readingDueInk;
  final Color readingHelpOutline;
  final Color homeGoldTint;
  final Color statsChartNavy;
  final Color statsChartBlue;
  final Color statsChartQuiet;
  final Color statsSilver;

  @override
  AppColors copyWith({
    Color? primary,
    Color? onPrimary,
    Color? gold,
    Color? background,
    Color? surface,
    Color? header,
    Color? onHeader,
    Color? ink,
    Color? muted,
    Color? placeholder,
    Color? outline,
    Color? control,
    Color? selected,
    Color? shadow,
    Color? accountSignOut,
    Color? readingDone,
    Color? onReadingDone,
    Color? readingDoneSurface,
    Color? readingDoneInk,
    Color? readingDueSurface,
    Color? readingDueInk,
    Color? readingHelpOutline,
    Color? homeGoldTint,
    Color? statsChartNavy,
    Color? statsChartBlue,
    Color? statsChartQuiet,
    Color? statsSilver,
  }) => AppColors._(
    primary: primary ?? this.primary,
    onPrimary: onPrimary ?? this.onPrimary,
    gold: gold ?? this.gold,
    background: background ?? this.background,
    surface: surface ?? this.surface,
    header: header ?? this.header,
    onHeader: onHeader ?? this.onHeader,
    ink: ink ?? this.ink,
    muted: muted ?? this.muted,
    placeholder: placeholder ?? this.placeholder,
    outline: outline ?? this.outline,
    control: control ?? this.control,
    selected: selected ?? this.selected,
    shadow: shadow ?? this.shadow,
    accountSignOut: accountSignOut ?? this.accountSignOut,
    readingDone: readingDone ?? this.readingDone,
    onReadingDone: onReadingDone ?? this.onReadingDone,
    readingDoneSurface: readingDoneSurface ?? this.readingDoneSurface,
    readingDoneInk: readingDoneInk ?? this.readingDoneInk,
    readingDueSurface: readingDueSurface ?? this.readingDueSurface,
    readingDueInk: readingDueInk ?? this.readingDueInk,
    readingHelpOutline: readingHelpOutline ?? this.readingHelpOutline,
    homeGoldTint: homeGoldTint ?? this.homeGoldTint,
    statsChartNavy: statsChartNavy ?? this.statsChartNavy,
    statsChartBlue: statsChartBlue ?? this.statsChartBlue,
    statsChartQuiet: statsChartQuiet ?? this.statsChartQuiet,
    statsSilver: statsSilver ?? this.statsSilver,
  );

  @override
  AppColors lerp(covariant AppColors? other, double t) {
    if (other == null) return this;
    return AppColors._(
      primary: Color.lerp(primary, other.primary, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      gold: Color.lerp(gold, other.gold, t)!,
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      header: Color.lerp(header, other.header, t)!,
      onHeader: Color.lerp(onHeader, other.onHeader, t)!,
      ink: Color.lerp(ink, other.ink, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
      placeholder: Color.lerp(placeholder, other.placeholder, t)!,
      outline: Color.lerp(outline, other.outline, t)!,
      control: Color.lerp(control, other.control, t)!,
      selected: Color.lerp(selected, other.selected, t)!,
      shadow: Color.lerp(shadow, other.shadow, t)!,
      accountSignOut: Color.lerp(accountSignOut, other.accountSignOut, t)!,
      readingDone: Color.lerp(readingDone, other.readingDone, t)!,
      onReadingDone: Color.lerp(onReadingDone, other.onReadingDone, t)!,
      readingDoneSurface: Color.lerp(
        readingDoneSurface,
        other.readingDoneSurface,
        t,
      )!,
      readingDoneInk: Color.lerp(readingDoneInk, other.readingDoneInk, t)!,
      readingDueSurface: Color.lerp(
        readingDueSurface,
        other.readingDueSurface,
        t,
      )!,
      readingDueInk: Color.lerp(readingDueInk, other.readingDueInk, t)!,
      readingHelpOutline: Color.lerp(
        readingHelpOutline,
        other.readingHelpOutline,
        t,
      )!,
      homeGoldTint: Color.lerp(homeGoldTint, other.homeGoldTint, t)!,
      statsChartNavy: Color.lerp(statsChartNavy, other.statsChartNavy, t)!,
      statsChartBlue: Color.lerp(statsChartBlue, other.statsChartBlue, t)!,
      statsChartQuiet: Color.lerp(statsChartQuiet, other.statsChartQuiet, t)!,
      statsSilver: Color.lerp(statsSilver, other.statsSilver, t)!,
    );
  }
}

extension AppColorsContext on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}

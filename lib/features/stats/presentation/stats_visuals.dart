import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/theme/app_colors.dart';
import '../../home/presentation/widgets/home_ui.dart';

class StatsIcon extends StatelessWidget {
  const StatsIcon(this.name, {super.key, this.size = 24});
  final String name;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final color = switch (name) {
      'menu' || 'bell' => colors.onHeader,
      'book' || 'selected_stats' => colors.primary,
      'silver' => colors.statsSilver,
      'bronze' => colors.readingDueInk,
      'gold' || 'trophy' => colors.gold,
      'group' => colors.readingDone,
      _ => colors.muted,
    };
    return SizedBox.square(
      dimension: size.r,
      child: SvgPicture.asset(
        'assets/stats/$name.svg',
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
        excludeFromSemantics: true,
      ),
    );
  }
}

class StatsPanel extends StatelessWidget {
  const StatsPanel({super.key, required this.child, this.padding = 16});
  final Widget child;
  final double padding;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.all(padding.r),
    decoration: BoxDecoration(
      color: context.colors.surface,
      borderRadius: BorderRadius.circular(16.r),
      boxShadow: [
        BoxShadow(
          color: context.colors.shadow,
          offset: Offset(0, 2.r),
          blurRadius: 6.r,
        ),
      ],
    ),
    child: child,
  );
}

TextStyle statsHeading(BuildContext context) =>
    homeText(18, 28, context.colors.ink, strong: true);

TextStyle statsCaption(BuildContext context) =>
    homeText(13, 20, context.colors.muted);

class StatsSkeleton extends StatelessWidget {
  const StatsSkeleton({super.key});

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'جارٍ تحميل الإحصاءات',
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 16.r,
      children: [
        for (final height in [112.0, 116.0, 108.0, 200.0, 140.0])
          StatsPanel(
            child: Container(
              height: (height - 32).r,
              decoration: BoxDecoration(
                color: context.colors.control,
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
          ),
      ],
    ),
  );
}

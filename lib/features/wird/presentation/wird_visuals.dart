import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/theme/app_colors.dart';
import '../../home/domain/home_state.dart';
import '../../home/presentation/widgets/home_ui.dart';

class WirdIcon extends StatelessWidget {
  const WirdIcon(this.name, this.size, {super.key});
  final String name;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final color = switch (name) {
      'back' => colors.onHeader,
      'book' => colors.gold,
      'done' => colors.onReadingDone,
      _ => colors.readingDueInk,
    };
    return SvgPicture.asset(
      'assets/wird/$name.svg',
      width: size.r,
      height: size.r,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      excludeFromSemantics: true,
    );
  }
}

class WirdPanel extends StatelessWidget {
  const WirdPanel({super.key, required this.padding, required this.child});
  final double padding;
  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.all(padding.r),
    decoration: BoxDecoration(
      color: context.colors.surface,
      borderRadius: BorderRadius.circular(16.r),
      boxShadow: [
        BoxShadow(
          color: context.colors.shadow,
          blurRadius: 6.r,
          offset: Offset(0, 2.h),
        ),
      ],
    ),
    child: child,
  );
}

class WirdAssignment extends StatelessWidget {
  const WirdAssignment({super.key, required this.card});
  final HomeKhatma card;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final end = card.cycle.end.toLocal();
    const weekdays = [
      'الاثنين',
      'الثلاثاء',
      'الأربعاء',
      'الخميس',
      'الجمعة',
      'السبت',
      'الأحد',
    ];
    final day = weekdays[end.weekday - 1];
    final time = MaterialLocalizations.of(
      context,
    ).formatTimeOfDay(TimeOfDay.fromDateTime(end), alwaysUse24HourFormat: true);
    return WirdPanel(
      padding: 24,
      child: Column(
        spacing: 12.h,
        children: [
          Container(
            width: 80.r,
            height: 80.r,
            decoration: BoxDecoration(
              color: colors.homeGoldTint,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const WirdIcon('book', 48),
          ),
          Text(
            'الجزء ${homeNumber(card.cycle.juzFor(card.slot))}',
            style: homeText(
              28,
              38,
              colors.ink,
            ).copyWith(fontWeight: FontWeight.w700),
          ),
          Text(
            'اقرأ من مصحفك الورقي ثم سجّل إتمامك هنا',
            textAlign: TextAlign.center,
            style: homeText(13, 20, colors.muted),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: colors.readingDueSurface,
              borderRadius: BorderRadius.circular(24.r),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 4.w,
              children: [
                const WirdIcon('clock', 16),
                Flexible(
                  child: Text(
                    'آخر موعد: $day \u2066$time\u2069',
                    textAlign: TextAlign.center,
                    style: homeText(12, 16, colors.readingDueInk, strong: true),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

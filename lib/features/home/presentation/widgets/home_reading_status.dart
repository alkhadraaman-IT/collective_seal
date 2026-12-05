import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../khatma/domain/khatma.dart';
import '../../domain/home_state.dart';
import 'home_ui.dart';

class HomeReadingStatus extends StatelessWidget {
  const HomeReadingStatus({super.key, required this.card});

  final HomeKhatma card;

  String _remaining(Duration duration) {
    final days = (duration.inMinutes / Duration.minutesPerDay).ceil();
    if (days == 2) return 'متبقي يومان';
    if (duration.inHours >= 24) {
      return days == 1 ? 'متبقي يوم' : 'متبقي ${homeNumber(days)} أيام';
    }
    final hours = (duration.inMinutes / Duration.minutesPerHour).ceil();
    if (hours > 1) return 'متبقي ${homeNumber(hours)} ساعات';
    if (hours == 1 && duration.inMinutes == 60) return 'متبقي ساعة';
    final minutes = duration.inMinutes;
    return minutes <= 1
        ? 'متبقي أقل من دقيقة'
        : 'متبقي ${homeNumber(minutes)} دقيقة';
  }

  String get _status {
    if (card.cycle.number == 0) return 'لم تبدأ بعد';
    if (!card.isDone) return _remaining(card.cycle.remaining);
    return switch (card.khatma.type) {
      KhatmaType.daily => 'تم — غدًا',
      KhatmaType.weekly => 'تم — الأسبوع القادم',
      KhatmaType.monthly => 'تم — الشهر القادم',
    };
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final done = card.isDone;
    final juz = homeNumber(card.displayedJuz);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            done ? 'الجزء القادم: $juz' : 'دورتك: الجزء $juz',
            style: homeText(
              15,
              done ? 24 : 20,
              done ? colors.muted : colors.ink,
              strong: !done,
            ),
          ),
        ),
        SizedBox(width: 4.w),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
          decoration: BoxDecoration(
            color: done ? colors.readingDoneSurface : colors.readingDueSurface,
            borderRadius: BorderRadius.circular(99.r),
          ),
          child: Row(
            spacing: 4.w,
            children: [
              HomeIcon(done ? 'complete_badge' : 'clock', 14),
              Text(
                _status,
                style: homeText(
                  12,
                  16,
                  done ? colors.readingDoneInk : colors.readingDueInk,
                  strong: true,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class HomeProgress extends StatelessWidget {
  const HomeProgress({super.key, required this.completed});

  final int completed;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final count =
        '${arabicNumber(completed)} / ${arabicNumber(Khatma.maxMembers)}';
    return Column(
      spacing: 4.h,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('تقدّم المجموعة', style: homeText(13, 20, colors.muted)),
            Text(
              count,
              textDirection: TextDirection.ltr,
              style: homeText(12, 16, colors.primary, strong: true),
            ),
          ],
        ),
        LinearProgressIndicator(
          value: completed / Khatma.maxMembers,
          minHeight: 8.h,
          borderRadius: BorderRadius.circular(99.r),
          color: colors.primary,
          backgroundColor: colors.surface.withValues(alpha: .8),
          trackGap: 0,
          stopIndicatorRadius: 0,
          semanticsLabel: 'تقدّم المجموعة',
        ),
      ],
    );
  }
}

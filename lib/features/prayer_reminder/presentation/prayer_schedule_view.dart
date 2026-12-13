import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/theme/app_colors.dart';
import '../domain/prayer_settings.dart';
import 'prayer_panels.dart';

class PrayerScheduleView extends StatelessWidget {
  const PrayerScheduleView({
    required this.schedule,
    required this.now,
    super.key,
  });

  final PrayerSchedule schedule;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final next = schedule.nextAfter(now);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (next != null)
          PrayerPanel(
            background: colors.header,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'الصلاة القادمة',
                  style: TextStyle(color: colors.onHeader, fontSize: 14.sp),
                ),
                SizedBox(height: 4.h),
                Text(
                  next.name.label,
                  style: TextStyle(color: colors.gold, fontSize: 30.sp),
                ),
                SizedBox(height: 4.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        'الوقت المتبقي',
                        style: TextStyle(
                          color: colors.onHeader,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      _countdown(next.at.difference(now)),
                      textDirection: TextDirection.ltr,
                      style: TextStyle(color: colors.onHeader, fontSize: 20.sp),
                    ),
                  ],
                ),
              ],
            ),
          ),
        for (final prayer in schedule.today)
          PrayerPanel(
            outline: next == prayer ? colors.gold : null,
            child: Row(
              children: [
                SvgPicture.asset(
                  'assets/prayer_reminder/${prayer.name.name}.svg',
                  colorFilter: ColorFilter.mode(
                    prayer.name == PrayerName.asr ? colors.gold : colors.muted,
                    BlendMode.srcIn,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        prayer.name.label,
                        style: TextStyle(fontSize: 16.sp),
                      ),
                      Text(
                        '${_two(prayer.at.hour)}:${_two(prayer.at.minute)}',
                        textDirection: TextDirection.ltr,
                        style: TextStyle(color: colors.muted, fontSize: 14.sp),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  String _countdown(Duration value) =>
      '${_two(value.inHours)}:${_two(value.inMinutes.remainder(60))}:${_two(value.inSeconds.remainder(60))}';

  String _two(int value) => value.toString().padLeft(2, '0');
}

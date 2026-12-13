import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_colors.dart';
import '../../home/presentation/widgets/home_ui.dart';
import '../domain/stats_state.dart';
import 'stats_visuals.dart';

class StatsChart extends StatelessWidget {
  const StatsChart(this.months, {super.key});
  final List<StatsMonth> months;

  static const _names = [
    'يناير',
    'فبراير',
    'مارس',
    'أبريل',
    'مايو',
    'يونيو',
    'يوليو',
    'أغسطس',
    'سبتمبر',
    'أكتوبر',
    'نوفمبر',
    'ديسمبر',
  ];

  @override
  Widget build(BuildContext context) {
    final maxCount = months.map((month) => month.total).fold(1, math.max);
    final colors = context.colors;
    return StatsPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12.r,
        children: [
          Text('آخر ٦ أشهر', style: statsHeading(context)),
          SizedBox(
            height: 128.r,
            child: Row(
              textDirection: TextDirection.ltr,
              crossAxisAlignment: CrossAxisAlignment.end,
              spacing: 8.w,
              children: [
                for (final (index, month) in months.indexed)
                  Expanded(
                    child: Tooltip(
                      message:
                          '${_names[month.month - 1]} ${homeNumber(month.year)}، ${homeNumber(month.total)} جزء',
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        spacing: 4.r,
                        children: [
                          Container(
                            width: 28.w,
                            height: (100 * month.total / maxCount).r,
                            decoration: BoxDecoration(
                              color: switch (index) {
                                0 => colors.gold,
                                1 => colors.statsChartNavy,
                                3 => colors.statsChartBlue,
                                _ => colors.statsChartQuiet,
                              },
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(8.r),
                              ),
                            ),
                          ),
                          Text(
                            _names[month.month - 1],
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: homeText(
                              12,
                              16,
                              index == 0 ? colors.ink : colors.muted,
                              strong: true,
                            ),
                          ),
                        ],
                      ),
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

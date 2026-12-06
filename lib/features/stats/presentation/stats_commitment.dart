import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_colors.dart';
import '../../home/presentation/widgets/home_ui.dart';
import '../domain/stats_state.dart';
import 'stats_visuals.dart';

class StatsCommitment extends StatelessWidget {
  const StatsCommitment(this.data, {super.key});
  final StatsState data;

  @override
  Widget build(BuildContext context) {
    final score = data.commitment;
    final colors = context.colors;
    return StatsPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8.r,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('الالتزام', style: statsHeading(context)),
              if (score != null)
                Text(
                  '\u2066${arabicNumber((score * 100).round())}٪\u2069',
                  style: homeText(15, 20, colors.readingDone, strong: true),
                ),
            ],
          ),
          LinearProgressIndicator(
            value: score ?? 0,
            minHeight: 12.r,
            borderRadius: BorderRadius.circular(99.r),
            color: colors.readingDone,
            backgroundColor: colors.control,
          ),
          Text(
            score == null
                ? 'لا توجد أوراد معيّنة بعد.'
                : 'أتممت قراءة ${homeNumber(data.onTime)} من أصل ${homeNumber(data.assigned)} وردًا في وقتها المحدد',
            style: statsCaption(context),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_colors.dart';
import '../../home/presentation/widgets/home_ui.dart';
import '../domain/stats_state.dart';
import 'stats_visuals.dart';

class StatsMedals extends StatelessWidget {
  const StatsMedals(this.data, {super.key});
  final StatsState data;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return StatsPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12.r,
        children: [
          Text('الأوسمة', style: statsHeading(context)),
          Row(
            children: [
              for (final medal in StatsMedal.values)
                Expanded(child: _medal(context, medal, colors)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _medal(BuildContext context, StatsMedal medal, AppColors colors) {
    final earned = data.earned(medal);
    final (label, fill, border) = switch (medal) {
      StatsMedal.bronze => (
        'البرونزي',
        colors.readingDueSurface,
        colors.readingHelpOutline,
      ),
      StatsMedal.silver => ('الفضي', colors.selected, colors.statsSilver),
      StatsMedal.gold => ('الذهبي', colors.homeGoldTint, colors.gold),
      StatsMedal.platinum => ('البلاتيني', colors.control, colors.muted),
    };
    return Tooltip(
      message: '$label · ${homeNumber(medal.threshold)} ختمة',
      child: Opacity(
        opacity: earned ? 1 : .5,
        child: Column(
          spacing: 4.r,
          children: [
            Container(
              width: 48.r,
              height: 48.r,
              decoration: BoxDecoration(
                color: earned ? fill : colors.control,
                border: Border.all(color: earned ? border : colors.outline),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: earned && medal == StatsMedal.platinum
                    ? Icon(
                        Icons.workspace_premium_outlined,
                        size: 24.r,
                        color: border,
                      )
                    : StatsIcon(earned ? medal.name : 'locked'),
              ),
            ),
            Text(
              label,
              style: homeText(
                12,
                16,
                earned ? colors.ink : colors.muted,
                strong: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

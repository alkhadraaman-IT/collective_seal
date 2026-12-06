import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_colors.dart';
import '../../home/presentation/widgets/home_ui.dart';
import '../domain/stats_state.dart';
import 'stats_visuals.dart';

class StatsSummary extends StatelessWidget {
  const StatsSummary(this.data, {super.key});
  final StatsState data;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 16.r,
      children: [
        StatsPanel(
          padding: 24,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 4.r,
                  children: [
                    Text(
                      'إجمالي الختمات المكتملة',
                      style: statsCaption(context),
                    ),
                    Text(
                      '${homeNumber(data.completed)} ختمة',
                      style: homeText(
                        28,
                        38,
                        colors.primary,
                      ).copyWith(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
              Container(
                width: 64.r,
                height: 64.r,
                decoration: BoxDecoration(
                  color: colors.homeGoldTint,
                  shape: BoxShape.circle,
                ),
                child: const Center(child: StatsIcon('trophy', size: 36)),
              ),
            ],
          ),
        ),
        Row(
          spacing: 12.w,
          children: [
            Expanded(
              child: _CountCard(
                'أجزاء قرأتها',
                data.read,
                'book',
                pending: data.pending,
              ),
            ),
            Expanded(child: _CountCard('ختمات نشطة', data.active, 'group')),
          ],
        ),
      ],
    );
  }
}

class _CountCard extends StatelessWidget {
  const _CountCard(this.label, this.count, this.icon, {this.pending = false});
  final String label;
  final int count;
  final String icon;
  final bool pending;

  @override
  Widget build(BuildContext context) => StatsPanel(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4.r,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            StatsIcon(icon),
            if (pending)
              Tooltip(
                message: 'قراءات بانتظار المزامنة',
                child: Icon(
                  Icons.cloud_upload_outlined,
                  size: 18.r,
                  color: context.colors.muted,
                ),
              ),
          ],
        ),
        Text(
          homeNumber(count),
          style: homeText(22, 32, context.colors.ink, strong: true),
        ),
        Text(label, style: statsCaption(context)),
      ],
    ),
  );
}

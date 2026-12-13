import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../khatma/domain/khatma.dart';
import '../../domain/home_state.dart';
import 'home_reading_status.dart';
import 'home_ui.dart';

class HomeCard extends StatelessWidget {
  const HomeCard({
    super.key,
    required this.card,
    required this.onRead,
    required this.onOpen,
  });
  final HomeKhatma card;
  final VoidCallback onRead;
  final VoidCallback onOpen;
  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final active = card.canRead;
    final type = switch (card.khatma.type) {
      KhatmaType.daily => 'يومية',
      KhatmaType.weekly => 'أسبوعية',
      KhatmaType.monthly => 'شهرية',
    };
    final cycle = card.cycle.number;
    final suffix = switch (cycle) {
      0 => 'قبل البداية',
      <= Khatma.maxMembers =>
        'الدورة ${homeNumber(cycle)} من ${homeNumber(Khatma.maxMembers)}',
      _ => 'الدورة ${homeNumber(cycle)}',
    };
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        border: Border.all(color: colors.surface, width: 1.r),
        borderRadius: BorderRadius.circular(16.r),
        color: active ? null : colors.surface.withValues(alpha: .6),
        gradient: active
            ? LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                stops: const [0, .6, 1],
                colors: [
                  colors.selected.withValues(alpha: .72),
                  colors.surface.withValues(alpha: .62),
                  colors.homeGoldTint.withValues(alpha: .68),
                ],
              )
            : null,
        boxShadow: [
          BoxShadow(
            color: colors.primary.withValues(alpha: active ? .08 : .06),
            blurRadius: (active ? 20 : 14).r,
            offset: Offset(0, (active ? 4 : 2).h),
          ),
        ],
      ),
      child: Column(
        spacing: 12.h,
        children: [
          InkWell(
            onTap: onOpen,
            borderRadius: BorderRadius.circular(8.r),
            child: Row(
              children: [
                Container(
                  width: 40.r,
                  height: 40.r,
                  decoration: BoxDecoration(
                    color:
                        (card.isDone
                                ? colors.readingDoneSurface
                                : colors.selected)
                            .withValues(alpha: .8),
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: colors.surface, width: 1.r),
                  ),
                  alignment: Alignment.center,
                  child: HomeIcon(card.isDone ? 'completed' : 'active', 20),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        card.khatma.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: homeText(18, 28, colors.ink, strong: true),
                      ),
                      Text(
                        '$type • $suffix',
                        style: homeText(13, 20, colors.muted),
                      ),
                    ],
                  ),
                ),
                if (card.pendingSync)
                  Padding(
                    padding: EdgeInsetsDirectional.only(end: 7.w),
                    child: Tooltip(
                      message: 'في انتظار المزامنة',
                      child: Icon(
                        Icons.cloud_upload_outlined,
                        size: 18.r,
                        color: colors.muted,
                      ),
                    ),
                  ),
                const HomeIcon('chevron', 20),
              ],
            ),
          ),
          Divider(
            height: 1.h,
            thickness: 1.h,
            color: colors.outline.withValues(alpha: .8),
          ),
          HomeReadingStatus(card: card),
          if (cycle > 0) ...[
            if (card.vacanciesKnown)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  'المقاعد الشاغرة: ${homeNumber(card.vacantSeats)} أجزاء',
                  style: homeText(13, 20, colors.muted),
                ),
              ),
            HomeProgress(completed: card.completedSlots),
          ],
          if (active)
            Padding(
              padding: EdgeInsets.only(top: 4.h),
              child: SizedBox(
                width: double.infinity,
                child: HomeAction(
                  title: 'تم القراءة',
                  icon: 'done',
                  reading: true,
                  onTap: onRead,
                ),
              ),
            ),
          if (card.syncError case final error?)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Text(error, style: homeText(13, 20, colors.readingDueInk)),
            ),
        ],
      ),
    );
  }
}

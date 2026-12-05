import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../khatma/domain/khatma.dart';
import '../../domain/home_state.dart';
import 'home_card.dart';
import 'home_navigation.dart';
import 'home_placeholders.dart';
import 'home_ui.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({
    super.key,
    required this.data,
    required this.onOpen,
    required this.onOpenKhatma,
    required this.onRead,
  });

  final HomeState data;
  final ValueChanged<HomeDestination> onOpen;
  final ValueChanged<String> onOpenKhatma;
  final ValueChanged<HomeKhatma> onRead;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (data.isOffline || data.syncError != null)
          Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: Row(
              spacing: 8.w,
              children: [
                Icon(
                  data.isOffline
                      ? Icons.cloud_off_outlined
                      : Icons.info_outline,
                  size: 18.r,
                  color: colors.muted,
                ),
                Expanded(
                  child: Text(
                    data.syncError ?? 'أنت غير متصل - يتم الحفظ محلياً',
                    style: homeText(13, 20, colors.muted),
                  ),
                ),
              ],
            ),
          ),
        if (data.khatmas.isEmpty)
          const HomeEmpty()
        else ...[
          Text(
            data.name == null ? 'أهلاً بك' : 'أهلاً ${data.name}',
            style: homeText(22, 32, colors.ink, strong: true),
          ),
          SizedBox(height: 4.h),
          Text(
            data.khatmas.any(
                  (card) =>
                      card.canRead && card.khatma.type == KhatmaType.weekly,
                )
                ? 'عندك جزء بحاجة للقراءة هذا الأسبوع'
                : data.khatmas.any((card) => card.canRead)
                ? 'عندك جزء بحاجة للقراءة'
                : 'تابع ختماتك والأجزاء القادمة',
            style: homeText(15, 24, colors.muted),
          ),
          SizedBox(height: 16.h),
          Column(
            spacing: 12.h,
            children: [
              for (final card in data.khatmas)
                HomeCard(
                  key: ValueKey(card.khatma.id),
                  card: card,
                  onOpen: () => onOpenKhatma(card.khatma.id),
                  onRead: () => onRead(card),
                ),
            ],
          ),
        ],
        SizedBox(height: 20.h),
        Row(
          spacing: 12.w,
          children: [
            Expanded(
              child: HomeAction(
                title: HomeDestination.join.label,
                icon: 'join',
                outlined: true,
                onTap: () => onOpen(HomeDestination.join),
              ),
            ),
            Expanded(
              child: HomeAction(
                title: HomeDestination.create.label,
                icon: 'create',
                onTap: () => onOpen(HomeDestination.create),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import 'home_ui.dart';

class HomeSkeleton extends StatelessWidget {
  const HomeSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      label: 'جارٍ تحميل الختمات',
      child: ExcludeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12.h,
          children: [
            _bar(context, 96.w, 24.h),
            _bar(context, 220.w, 16.h),
            SizedBox(height: 4.h),
            for (final active in [true, false])
              DecoratedBox(
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Padding(
                  padding: EdgeInsets.all(17.r),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 12.h,
                    children: [
                      Row(
                        spacing: 8.w,
                        children: [
                          _bar(context, 40.r, 40.r),
                          _bar(context, 140.w, 22.h),
                        ],
                      ),
                      _bar(context, double.infinity, 1.h),
                      _bar(context, 124.w, 20.h),
                      if (active) ...[
                        _bar(context, double.infinity, 8.h),
                        _bar(context, double.infinity, 44.h),
                      ],
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _bar(BuildContext context, double width, double height) => Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      color: context.colors.outline,
      borderRadius: BorderRadius.circular(10.r),
    ),
  );
}

class HomeEmpty extends StatelessWidget {
  const HomeEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 26.h, horizontal: 12.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8.h,
        children: [
          Center(
            child: Container(
              height: 112.r,
              width: 112.r,
              padding: EdgeInsets.all(13.r),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: colors.selected.withValues(alpha: .7),
                border: Border.all(color: colors.surface, width: 1.r),
              ),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: colors.surface,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: colors.gold.withValues(alpha: .55),
                    width: 1.r,
                  ),
                ),
                child: const Center(child: HomeIcon('active', 20)),
              ),
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            'لا توجد ختمات بعد',
            textAlign: TextAlign.center,
            style: homeText(22, 32, colors.ink, strong: true),
          ),
          Text(
            'انضم إلى ختمة أو أنشئ ختمة جديدة.',
            textAlign: TextAlign.center,
            style: homeText(15, 24, colors.muted),
          ),
        ],
      ),
    );
  }
}

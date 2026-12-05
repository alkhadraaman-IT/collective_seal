import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/errors/failure.dart';
import '../../../core/theme/app_colors.dart';

class PrayerPanel extends StatelessWidget {
  const PrayerPanel({
    required this.child,
    this.background,
    this.outline,
    super.key,
  });

  final Widget child;
  final Color? background;
  final Color? outline;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: background ?? colors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: outline == null ? null : Border.all(color: outline!),
        boxShadow: [
          BoxShadow(
            color: colors.shadow,
            blurRadius: 12.r,
            offset: Offset(0, 3.h),
          ),
        ],
      ),
      child: child,
    );
  }
}

class PrayerLoadError extends StatelessWidget {
  const PrayerLoadError({required this.error, this.retry, super.key});

  final Object error;
  final VoidCallback? retry;

  @override
  Widget build(BuildContext context) => PrayerPanel(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          error is Failure
              ? (error as Failure).message
              : 'تعذّر تحميل مواقيت الصلاة.',
        ),
        if (retry != null)
          TextButton(onPressed: retry, child: const Text('إعادة المحاولة')),
      ],
    ),
  );
}

class PrayerSkeleton extends StatelessWidget {
  const PrayerSkeleton({super.key});

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'جارٍ تحميل مواقيت الصلاة',
    child: Column(
      children: [
        for (var index = 0; index < 5; index++)
          PrayerPanel(
            child: SizedBox(
              width: double.infinity,
              height: 24.h,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: context.colors.control,
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
            ),
          ),
      ],
    ),
  );
}

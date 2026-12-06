import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_colors.dart';

class RosterMessage extends StatelessWidget {
  const RosterMessage(this.message, {super.key, this.retry});
  final String message;
  final VoidCallback? retry;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: EdgeInsets.all(16.r),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message, textAlign: TextAlign.center),
          if (retry != null)
            TextButton(onPressed: retry, child: const Text('إعادة المحاولة')),
        ],
      ),
    ),
  );
}

class RosterSkeleton extends StatelessWidget {
  const RosterSkeleton({super.key});

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'جارٍ تحميل قائمة الأعضاء',
    child: ListView(
      padding: EdgeInsets.all(16.r),
      children: [
        for (final height in [50, 68, 68, 68])
          Container(
            height: height.h,
            margin: EdgeInsets.only(bottom: 8.h),
            decoration: BoxDecoration(
              color: context.colors.control,
              borderRadius: BorderRadius.circular(16.r),
            ),
          ),
      ],
    ),
  );
}

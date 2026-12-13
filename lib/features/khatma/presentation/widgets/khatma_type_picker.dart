import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/khatma.dart';

class KhatmaTypePicker extends StatelessWidget {
  const KhatmaTypePicker({
    required this.value,
    required this.onChanged,
    super.key,
  });

  final KhatmaType value;
  final ValueChanged<KhatmaType>? onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    const options = {
      KhatmaType.weekly: 'أسبوعية',
      KhatmaType.daily: 'يومية',
      KhatmaType.monthly: 'شهرية',
    };
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.control,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(4.r),
        child: Row(
          children: [
            for (final option in options.entries)
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 2.w),
                  child: Semantics(
                    selected: value == option.key,
                    child: Material(
                      color: value == option.key
                          ? colors.primary
                          : colors.control,
                      borderRadius: BorderRadius.circular(8.r),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(8.r),
                        onTap: onChanged == null
                            ? null
                            : () => onChanged!(option.key),
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 8.h),
                          child: Text(
                            option.value,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: value == option.key
                                  ? colors.onPrimary
                                  : colors.muted,
                              fontSize: 12.sp,
                              height: 16 / 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

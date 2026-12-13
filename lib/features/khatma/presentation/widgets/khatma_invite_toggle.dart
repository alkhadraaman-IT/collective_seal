import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/form_field_label.dart';

class KhatmaInviteToggle extends StatelessWidget {
  const KhatmaInviteToggle({required this.value, this.onChanged, super.key});

  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final helperStyle = TextStyle(
      fontSize: 13.sp,
      height: 20 / 13,
      color: colors.muted,
    );
    return Column(
      children: [
        Divider(height: 1.h, color: colors.outline),
        SizedBox(height: 9.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const FormFieldLabel('دعوة أعضاء عند الإنشاء'),
                  Text('إظهار رابط الدعوة فور الإنشاء', style: helperStyle),
                ],
              ),
            ),
            Semantics(
              label: 'إظهار الدعوة فور الإنشاء',
              child: SizedBox(
                width: 44.w,
                height: 28.h,
                child: FittedBox(
                  child: Switch(
                    value: value,
                    onChanged: onChanged,
                    activeTrackColor: colors.primary,
                    activeThumbColor: colors.onPrimary,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

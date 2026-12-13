import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/khatma.dart';

class KhatmaGenderPicker extends StatelessWidget {
  const KhatmaGenderPicker({
    required this.value,
    required this.onChanged,
    super.key,
  });

  final KhatmaGender value;
  final ValueChanged<KhatmaGender>? onChanged;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      for (final gender in KhatmaGender.values) ...[
        if (gender != KhatmaGender.values.first) SizedBox(width: 12.w),
        Expanded(child: _option(context, gender)),
      ],
    ],
  );

  Widget _option(BuildContext context, KhatmaGender gender) {
    final colors = context.colors;
    final selected = value == gender;
    final radius = BorderRadius.circular(12.r);
    return Semantics(
      selected: selected,
      child: Material(
        color: selected ? colors.selected : colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(color: selected ? colors.primary : colors.outline),
        ),
        child: InkWell(
          borderRadius: radius,
          onTap: onChanged == null ? null : () => onChanged!(gender),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 13.h, horizontal: 3.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 18.r,
                  height: 18.r,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: selected ? colors.primary : colors.surface,
                    border: Border.all(
                      color: selected ? colors.primary : colors.placeholder,
                    ),
                  ),
                  child: selected
                      ? SvgPicture.asset(
                          'assets/create_khatma/selected.svg',
                          colorFilter: ColorFilter.mode(
                            colors.onPrimary,
                            BlendMode.srcIn,
                          ),
                        )
                      : null,
                ),
                SizedBox(width: 8.w),
                Flexible(
                  child: Text(
                    gender == KhatmaGender.male ? 'مجموعة رجال' : 'مجموعة نساء',
                    style: TextStyle(
                      color: selected ? colors.primary : colors.ink,
                      fontSize: 15.sp,
                      height: 20 / 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

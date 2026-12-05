import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_colors.dart';

class FormFieldLabel extends StatelessWidget {
  const FormFieldLabel(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) => Text(
    label,
    style: TextStyle(
      fontSize: 15.sp,
      height: 20 / 15,
      fontWeight: FontWeight.w600,
      color: context.colors.ink,
    ),
  );
}

InputDecoration appFieldDecoration(BuildContext context, {String? hint}) {
  final border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(12.r),
    borderSide: BorderSide(color: context.colors.outline),
  );
  return InputDecoration(
    isDense: true,
    hintText: hint,
    hintStyle: TextStyle(color: context.colors.placeholder),
    contentPadding: EdgeInsets.symmetric(horizontal: 17.w, vertical: 13.h),
    border: border,
    enabledBorder: border,
    focusedBorder: border.copyWith(
      borderSide: BorderSide(color: context.colors.primary),
    ),
  );
}

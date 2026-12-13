import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/theme/app_colors.dart';

String arabicNumber(int number) {
  const digits = '٠١٢٣٤٥٦٧٨٩';
  return number.toString().replaceAllMapped(
    RegExp(r'[0-9]'),
    (match) => digits[int.parse(match[0]!)],
  );
}

String homeNumber(int number) => '\u2066${arabicNumber(number)}\u2069';

TextStyle homeText(
  double size,
  double line,
  Color color, {
  bool strong = false,
}) => TextStyle(
  color: color,
  fontSize: size.sp,
  height: line / size,
  fontWeight: strong ? FontWeight.w600 : FontWeight.w400,
);

class HomeIcon extends StatelessWidget {
  const HomeIcon(this.name, this.size, {super.key});

  final String name;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final color = switch (name) {
      'menu' || 'bell' => colors.onHeader,
      'create' => colors.onPrimary,
      'done' => colors.onReadingDone,
      'home' || 'active' || 'join' => colors.primary,
      'completed' => colors.readingDone,
      'complete_badge' => colors.readingDoneInk,
      'clock' => colors.readingDueInk,
      _ => colors.muted,
    };
    return SvgPicture.asset(
      'assets/home/$name.svg',
      width: size.r,
      height: size.r,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      excludeFromSemantics: true,
    );
  }
}

class HomeAction extends StatelessWidget {
  const HomeAction({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
    this.outlined = false,
    this.reading = false,
  });

  final String title;
  final String icon;
  final VoidCallback onTap;
  final bool outlined;
  final bool reading;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12.r),
    );
    final child = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        HomeIcon(icon, 20),
        SizedBox(width: (reading ? 8 : 4).w),
        Flexible(
          child: Text(
            title,
            style: homeText(
              15,
              20,
              outlined
                  ? colors.primary
                  : reading
                  ? colors.onReadingDone
                  : colors.onPrimary,
              strong: true,
            ),
          ),
        ),
      ],
    );
    if (outlined) {
      return OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          minimumSize: Size(0, 46.h),
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
          side: BorderSide(color: colors.primary),
          backgroundColor: colors.surface,
          shape: shape,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        child: child,
      );
    }
    return FilledButton(
      onPressed: onTap,
      style: FilledButton.styleFrom(
        minimumSize: Size(0, (reading ? 44 : 46).h),
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
        backgroundColor: reading ? colors.readingDone : colors.primary,
        shape: shape,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: child,
    );
  }
}

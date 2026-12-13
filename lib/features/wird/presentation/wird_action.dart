import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_colors.dart';
import '../../home/presentation/widgets/home_ui.dart';
import 'wird_visuals.dart';

class WirdAction extends StatelessWidget {
  const WirdAction({
    super.key,
    required this.icon,
    required this.label,
    this.onPressed,
  });
  final String icon;
  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final help = icon == 'help';
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12.r),
    );
    final child = Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 8.w,
      children: [
        WirdIcon(icon, 20),
        Flexible(
          child: Text(
            label,
            style: homeText(
              15,
              20,
              help ? colors.readingDueInk : colors.onReadingDone,
              strong: true,
            ),
          ),
        ),
      ],
    );
    return help
        ? OutlinedButton(
            onPressed: onPressed,
            style: OutlinedButton.styleFrom(
              minimumSize: Size(0, 54.h),
              shape: shape,
              backgroundColor: colors.surface,
              side: BorderSide(color: colors.readingHelpOutline),
            ),
            child: child,
          )
        : FilledButton(
            onPressed: onPressed,
            style: FilledButton.styleFrom(
              minimumSize: Size(0, 52.h),
              shape: shape,
              backgroundColor: colors.readingDone,
              disabledBackgroundColor: colors.readingDone,
            ),
            child: child,
          );
  }
}

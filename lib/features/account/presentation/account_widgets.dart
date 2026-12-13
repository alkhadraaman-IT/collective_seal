import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/theme/app_colors.dart';
import '../../home/presentation/widgets/home_ui.dart';

class AccountIcon extends StatelessWidget {
  const AccountIcon(this.name, this.size, {super.key});

  final String name;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final color = switch (name) {
      'header_menu' || 'header_bell' => colors.onHeader,
      'exit' || 'exit_chevron' => colors.accountSignOut,
      'chevron' ||
      'muted_chevron' ||
      'nav_home' ||
      'nav_stats' ||
      'nav_prayer' => colors.muted,
      _ => colors.primary,
    };
    return SizedBox.square(
      dimension: size.r,
      child: SvgPicture.asset(
        'assets/account/$name.svg',
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
        excludeFromSemantics: true,
      ),
    );
  }
}

class AccountMenuRow extends StatelessWidget {
  const AccountMenuRow(
    this.label,
    this.icon, {
    super.key,
    required this.onTap,
    this.chevron = 'chevron',
  });

  final String label;
  final String icon;
  final VoidCallback? onTap;
  final String chevron;

  @override
  Widget build(BuildContext context) => AccountSurface(
    child: InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Row(
          spacing: 12.w,
          children: [
            AccountIcon(icon, 20),
            Expanded(
              child: Text(
                label,
                style: homeText(
                  15,
                  20,
                  icon == 'exit'
                      ? context.colors.accountSignOut
                      : context.colors.ink,
                  strong: true,
                ),
              ),
            ),
            AccountIcon(chevron, 20),
          ],
        ),
      ),
    ),
  );
}

class AccountSurface extends StatelessWidget {
  const AccountSurface({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(16.r);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: context.colors.shadow,
            offset: Offset(0, 2.h),
            blurRadius: 6.r,
          ),
        ],
      ),
      child: Material(
        color: context.colors.surface,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: child,
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import 'home_ui.dart';

enum HomeDestination {
  home('الرئيسية', 'home'),
  stats('الإحصاءات', 'stats'),
  prayer('الصلاة', 'prayer'),
  account('حسابي', 'account'),
  appearance('المظهر', 'appearance'),
  help('المساعدة', 'help'),
  notifications('الإشعارات', 'bell'),
  join('انضم لختمة', 'join'),
  create('إنشاء ختمة', 'create');

  const HomeDestination(this.label, this.icon);

  final String label;
  final String icon;
}

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.onOpen,
    this.title = 'ختماتي',
    this.menuIcon,
    this.notificationIcon,
  });

  final ValueChanged<HomeDestination> onOpen;
  final String title;
  final Widget? menuIcon;
  final Widget? notificationIcon;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Material(
      color: colors.primary,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _button(
                context,
                'القائمة',
                menuIcon ?? const HomeIcon('menu', 24),
                () => Scaffold.of(context).openDrawer(),
              ),
              Text(
                title,
                style: homeText(18, 28, colors.surface, strong: true),
              ),
              _button(
                context,
                'الإشعارات',
                notificationIcon ?? const HomeIcon('bell', 24),
                () => onOpen(HomeDestination.notifications),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _button(
    BuildContext context,
    String label,
    Widget icon,
    VoidCallback onTap,
  ) => SizedBox(
    width: 40.r,
    height: 40.r,
    child: IconButton(
      padding: EdgeInsets.zero,
      tooltip: label,
      onPressed: onTap,
      icon: icon,
    ),
  );
}

class HomeBottomBar extends StatelessWidget {
  const HomeBottomBar({
    super.key,
    required this.onOpen,
    this.selected = HomeDestination.home,
    this.iconFor,
  });

  final ValueChanged<HomeDestination> onOpen;
  final HomeDestination selected;
  final Widget Function(HomeDestination)? iconFor;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Material(
      color: colors.surface,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: colors.outline)),
        ),
        child: SafeArea(
          top: false,
          minimum: EdgeInsets.only(
            top: 9.h,
            bottom: 8.h,
            left: 8.w,
            right: 8.w,
          ),
          child: Row(
            children: [
              for (final destination in [
                HomeDestination.home,
                HomeDestination.stats,
                HomeDestination.prayer,
                HomeDestination.account,
              ])
                Expanded(
                  child: Semantics(
                    selected: destination == selected,
                    child: InkWell(
                      onTap: () => onOpen(destination),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 4.h,
                        children: [
                          iconFor?.call(destination) ??
                              HomeIcon(destination.icon, 24),
                          Text(
                            destination.label,
                            style: homeText(
                              12,
                              16,
                              destination == selected
                                  ? colors.primary
                                  : colors.muted,
                              strong: true,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

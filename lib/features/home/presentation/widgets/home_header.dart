part of 'home_navigation.dart';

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
      color: colors.header,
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
                style: homeText(18, 28, colors.onHeader, strong: true),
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

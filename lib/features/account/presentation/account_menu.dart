import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../home/presentation/widgets/home_navigation.dart';
import 'account_widgets.dart';

class AccountMenu extends StatelessWidget {
  const AccountMenu({super.key, required this.onOpen, required this.onSignOut});

  final ValueChanged<HomeDestination>? onOpen;
  final VoidCallback? onSignOut;

  @override
  Widget build(BuildContext context) => Column(
    spacing: 8.h,
    children: [
      for (final (label, icon, destination, chevron) in const [
        ('إحصاءاتي', 'stats', HomeDestination.stats, 'chevron'),
        ('ختماتي', 'khatmas', HomeDestination.home, 'chevron'),
        ('مذكرة الصلاة', 'prayer', HomeDestination.prayer, 'chevron'),
        ('الإشعارات', 'bell', HomeDestination.notifications, 'chevron'),
        ('المظهر', 'appearance', HomeDestination.appearance, 'muted_chevron'),
        ('المساعدة', 'help', HomeDestination.help, 'muted_chevron'),
      ])
        AccountMenuRow(
          label,
          icon,
          onTap: onOpen == null ? null : () => onOpen!(destination),
          chevron: chevron,
        ),
      Padding(
        padding: EdgeInsets.only(top: 8.h),
        child: AccountMenuRow(
          'تسجيل الخروج',
          'exit',
          onTap: onSignOut,
          chevron: 'exit_chevron',
        ),
      ),
    ],
  );
}

Future<bool?> confirmAccountSignOut(BuildContext context) => showDialog<bool>(
  context: context,
  builder: (context) => AlertDialog(
    title: const Text('تسجيل الخروج'),
    content: const Text(
      'لديك عمليات لم تتم مزامنتها. إذا سجلت الخروج الآن، ستفقدها. هل أنت متأكد؟',
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context, false),
        child: const Text('إلغاء'),
      ),
      FilledButton(
        onPressed: () => Navigator.pop(context, true),
        child: const Text('نعم'),
      ),
    ],
  ),
);

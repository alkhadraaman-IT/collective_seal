import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_colors.dart';
import '../../home/presentation/widgets/home_ui.dart';
import '../domain/member_roster.dart';
import 'roster_icon.dart';

class RosterMemberTile extends StatelessWidget {
  const RosterMemberTile({
    super.key,
    required this.member,
    required this.juz,
    required this.adherence,
    required this.waitDays,
  });

  final RosterMember member;
  final int? juz;
  final int? adherence;
  final int? waitDays;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final name = member.displayName.isEmpty ? 'عضو' : member.displayName;
    final details = member.standby
        ? ['بانتظار شاغر', if (waitDays case final days?) _elapsed(days)]
        : [
            if (juz case final part?) 'الجزء ${homeNumber(part)}',
            if (adherence case final percent?)
              'التزام \u2066${arabicNumber(percent)}٪\u2069',
          ];
    return Container(
      constraints: BoxConstraints(minHeight: 68.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: colors.shadow,
            offset: Offset(0, 2.h),
            blurRadius: 6.r,
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 4.h,
              children: [
                Text(name, style: homeText(15, 20, colors.ink, strong: true)),
                if (details.isNotEmpty)
                  Text(
                    details.join(' • '),
                    style: homeText(13, 20, colors.muted),
                  ),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          if (member.standby)
            FilledButton(
              onPressed: () => _comingSoon(context),
              style: FilledButton.styleFrom(
                backgroundColor: colors.primary,
                foregroundColor: colors.surface,
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                minimumSize: Size(0, 24.h),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
              child: Text(
                'إضافة',
                style: homeText(12, 16, colors.surface, strong: true),
              ),
            )
          else
            IconButton(
              onPressed: () => _showOptions(context, name),
              tooltip: 'خيارات العضو',
              style: IconButton.styleFrom(
                fixedSize: Size(36.w, 36.h),
                minimumSize: Size.zero,
                padding: EdgeInsets.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              icon: const RosterIcon('options', 20),
            ),
        ],
      ),
    );
  }
}

String _elapsed(int days) => switch (days) {
  0 => 'اليوم',
  1 => 'منذ يوم',
  2 => 'منذ يومين',
  >= 3 && <= 10 => 'منذ ${homeNumber(days)} أيام',
  _ => 'منذ ${homeNumber(days)} يومًا',
};

void _comingSoon(BuildContext context) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(const SnackBar(content: Text('قريباً')));
}

Future<void> _showOptions(BuildContext context, String name) async {
  final selected = await showModalBottomSheet<bool>(
    context: context,
    useSafeArea: true,
    showDragHandle: true,
    builder: (context) => SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(title: Text(name)),
          for (final option in ['إزالة من الختمة', 'تحويل لقائمة الانتظار'])
            ListTile(
              title: Text(option),
              onTap: () => Navigator.pop(context, true),
            ),
        ],
      ),
    ),
  );
  if (selected == true && context.mounted) _comingSoon(context);
}

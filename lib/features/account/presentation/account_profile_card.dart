import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_colors.dart';
import '../../home/presentation/widgets/home_ui.dart';
import '../domain/account_profile.dart';
import 'account_widgets.dart';

class AccountProfileCard extends StatelessWidget {
  const AccountProfileCard({super.key, this.profile});

  final AccountProfile? profile;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final name = profile?.name;
    final email = profile?.email;
    return AccountSurface(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
        child: Row(
          spacing: 16.w,
          children: [
            CircleAvatar(
              radius: 32.r,
              backgroundColor: profile == null
                  ? colors.control
                  : colors.primary,
              child: name == null
                  ? null
                  : Text(
                      name.characters.first,
                      style: homeText(22, 32, colors.onPrimary, strong: true),
                    ),
            ),
            Expanded(
              child: profile == null
                  ? Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Container(
                        width: 120.w,
                        height: 24.h,
                        decoration: BoxDecoration(
                          color: colors.control,
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                      ),
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 4.h,
                      children: [
                        Text(
                          name ?? 'الاسم غير متاح',
                          style: homeText(18, 28, colors.ink, strong: true),
                        ),
                        if (email != null)
                          Text(
                            email,
                            textDirection: TextDirection.ltr,
                            textAlign: TextAlign.right,
                            style: homeText(13, 20, colors.muted),
                          ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

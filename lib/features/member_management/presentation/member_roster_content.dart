import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_colors.dart';
import '../../home/presentation/widgets/home_ui.dart';
import '../../khatma/domain/khatma_cycle.dart';
import '../domain/member_roster.dart';
import 'roster_icon.dart';
import 'roster_section.dart';

class MemberRosterContent extends StatelessWidget {
  const MemberRosterContent({
    super.key,
    required this.snapshot,
    required this.filtering,
    required this.onSearch,
    required this.onRetry,
    required this.onRefresh,
    this.status,
  });

  final MemberRosterSnapshot snapshot;
  final bool filtering;
  final ValueChanged<String> onSearch;
  final VoidCallback onRetry;
  final Future<void> Function() onRefresh;
  final String? status;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final now = DateTime.now();
    final cycle = KhatmaCycle.forSchedule(
      snapshot.startDate,
      snapshot.type,
      now,
      snapshot.schedule,
    ).number;
    final active = snapshot.members.where((member) => !member.standby);
    final waitlist = snapshot.members.where((member) => member.standby);
    final searchBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide(color: colors.outline),
    );
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 24.h),
        children: [
          TextField(
            onChanged: onSearch,
            textInputAction: TextInputAction.search,
            style: homeText(15, 24, colors.ink),
            decoration: InputDecoration(
              hintText: 'ابحث عن عضو...',
              hintStyle: homeText(15, 24, colors.muted),
              prefixIcon: const Align(
                alignment: AlignmentDirectional.centerEnd,
                widthFactor: 1,
                child: RosterIcon('search', 20),
              ),
              prefixIconConstraints: BoxConstraints(minWidth: 32.w),
              isDense: true,
              constraints: BoxConstraints(minHeight: 50.h),
              contentPadding: EdgeInsetsDirectional.fromSTEB(
                0,
                13.5.h,
                14.w,
                13.5.h,
              ),
              filled: true,
              fillColor: colors.surface,
              border: searchBorder,
              enabledBorder: searchBorder,
              focusedBorder: searchBorder.copyWith(
                borderSide: BorderSide(color: colors.primary),
              ),
            ),
          ),
          if (status case final message?)
            Row(
              children: [
                Expanded(child: Text(message)),
                TextButton(
                  onPressed: onRetry,
                  child: const Text('إعادة المحاولة'),
                ),
              ],
            ),
          if (snapshot.members.isEmpty)
            Padding(
              padding: EdgeInsets.only(top: 24.h),
              child: Text(
                filtering
                    ? 'لا توجد نتائج مطابقة.'
                    : 'لا يوجد أعضاء في هذه الختمة.',
                textAlign: TextAlign.center,
              ),
            )
          else ...[
            SizedBox(height: 24.h),
            RosterSection(
              title: 'الأعضاء النشطون',
              total: snapshot.activeCount,
              members: active,
              cycle: cycle,
              cyclesPassed: snapshot.cyclesPassed,
              now: now,
            ),
            SizedBox(height: 24.h),
            RosterSection(
              title: 'قائمة الانتظار',
              total: snapshot.waitlistCount,
              members: waitlist,
              cycle: cycle,
              cyclesPassed: snapshot.cyclesPassed,
              now: now,
            ),
          ],
        ],
      ),
    );
  }
}

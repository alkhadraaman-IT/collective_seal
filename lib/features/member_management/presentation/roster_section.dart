import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_colors.dart';
import '../../home/presentation/widgets/home_ui.dart';
import '../../khatma/domain/khatma_cycle.dart';
import '../domain/member_roster.dart';
import 'roster_member_tile.dart';

class RosterSection extends StatelessWidget {
  const RosterSection({
    super.key,
    required this.title,
    required this.total,
    required this.members,
    required this.cycle,
    required this.cyclesPassed,
    required this.now,
  });

  final String title;
  final int total;
  final Iterable<RosterMember> members;
  final int cycle;
  final int cyclesPassed;
  final DateTime now;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: 8.h,
    children: [
      Text(
        '$title (${homeNumber(total)})',
        style: homeText(18, 28, context.colors.ink, strong: true),
      ),
      for (final member in members)
        RosterMemberTile(
          key: ValueKey(member.uid),
          member: member,
          juz: cycle > 0 && member.slot != null
              ? KhatmaCycle.juzForAssignment(cycle, member.slot!)
              : null,
          adherence: member.adherence(cyclesPassed),
          waitDays: member.waitDays(now),
        ),
    ],
  );
}

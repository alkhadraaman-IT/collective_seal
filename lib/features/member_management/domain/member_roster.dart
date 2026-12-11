import 'package:equatable/equatable.dart';

import '../../khatma/domain/khatma.dart';
import '../../khatma/domain/khatma_schedule.dart';

typedef RosterKey = ({String khatmaId, String adminId});

class RosterMember extends Equatable {
  const RosterMember({
    required this.uid,
    required this.displayName,
    required this.role,
    required this.standby,
    required this.completedReadings,
    this.slot,
    this.joinedAt,
  });

  final String uid;
  final String displayName;
  final String role;
  final bool standby;
  final int completedReadings;
  final int? slot;
  final DateTime? joinedAt;

  int? adherence(int cyclesPassed) => cyclesPassed == 0
      ? null
      : (100 * completedReadings / cyclesPassed).round();

  int? waitDays(DateTime now) {
    final joined = joinedAt;
    if (joined == null || joined.isAfter(now)) return null;
    return now.difference(joined).inDays;
  }

  @override
  List<Object?> get props => [
    uid,
    displayName,
    role,
    standby,
    completedReadings,
    slot,
    joinedAt,
  ];
}

class MemberRosterSnapshot extends Equatable {
  const MemberRosterSnapshot({
    required this.type,
    required this.startDate,
    required this.cyclesPassed,
    required this.activeCount,
    required this.waitlistCount,
    required this.members,
    this.schedule,
  });

  final KhatmaType type;
  final DateTime startDate;
  final int cyclesPassed;
  final int activeCount;
  final int waitlistCount;
  final List<RosterMember> members;
  final KhatmaSchedule? schedule;

  @override
  List<Object?> get props => [
    type,
    startDate,
    cyclesPassed,
    activeCount,
    waitlistCount,
    members,
    schedule,
  ];
}

enum RosterConnection { online, offline }

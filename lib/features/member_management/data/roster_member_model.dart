import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drift/drift.dart';

import '../../khatma/data/khatma_database.dart';
import '../../khatma/domain/khatma.dart';
import '../domain/member_roster.dart';

class RosterMemberModel extends RosterMember {
  const RosterMemberModel({
    required super.uid,
    required super.displayName,
    required super.role,
    required super.standby,
    required super.completedReadings,
    super.slot,
    super.joinedAt,
  });

  factory RosterMemberModel.fromFirestore(
    String uid,
    Map<String, dynamic> data,
    int completedReadings,
  ) {
    final slot = data['slot'];
    final joinedAt = data['joinedAt'];
    final standby = data['standby'] == true;
    return RosterMemberModel(
      uid: uid,
      displayName: (data['displayName'] as String?)?.trim() ?? '',
      role: data['role'] as String? ?? 'member',
      standby: standby,
      slot: !standby && slot is int && slot >= 0 && slot < Khatma.maxMembers
          ? slot
          : null,
      joinedAt: joinedAt is Timestamp ? joinedAt.toDate() : null,
      completedReadings: completedReadings,
    );
  }

  factory RosterMemberModel.fromDrift(MemberRosterEntry row) =>
      RosterMemberModel(
        uid: row.uid,
        displayName: row.displayName,
        role: row.role,
        standby: row.standby,
        slot: row.slot,
        joinedAt: row.joinedAt,
        completedReadings: row.completedReadings,
      );

  static MemberRosterEntriesCompanion toDrift(
    RosterKey key,
    RosterMember member,
  ) => MemberRosterEntriesCompanion.insert(
    khatmaId: key.khatmaId,
    adminId: key.adminId,
    uid: member.uid,
    displayName: member.displayName,
    role: member.role,
    standby: member.standby,
    completedReadings: member.completedReadings,
    slot: Value(member.slot),
    joinedAt: Value(member.joinedAt),
  );
}

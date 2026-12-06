import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/utils/app_logger.dart';
import '../../home/domain/home_state.dart';
import '../../khatma/data/khatma_remote_data_source.dart';
import '../../khatma/domain/khatma.dart';
import '../domain/member_roster.dart';
import '../domain/member_roster_use_cases.dart';
import 'roster_member_model.dart';

abstract interface class MemberRosterRemoteDataSource {
  String? get uid;
  Stream<String?> get accountChanges;
  Future<MemberRosterSnapshot> fetch(RosterKey key, DateTime now);
}

class FirestoreMemberRosterDataSource implements MemberRosterRemoteDataSource {
  const FirestoreMemberRosterDataSource(this._firestore, this._account);
  final FirebaseFirestore _firestore;
  final KhatmaRemoteDataSource _account;
  static const _server = GetOptions(source: Source.server);

  @override
  String? get uid => _account.uid;

  @override
  Stream<String?> get accountChanges => _account.accountChanges;

  @override
  Future<MemberRosterSnapshot> fetch(RosterKey key, DateTime now) async {
    try {
      final group = _firestore.collection('khatmas').doc(key.khatmaId);
      final khatma = (await group.get(_server)).data();
      if (khatma == null ||
          khatma['adminId'] != key.adminId ||
          uid != key.adminId) {
        throw rosterAccessDenied;
      }
      final type = KhatmaType.values.byName(khatma['type'] as String);
      final startDate = (khatma['startDate'] as Timestamp).toDate();
      final cycle = HomeCycle.forSchedule(startDate, type, now);
      final cyclesPassed = cycle.number > 0 ? cycle.number - 1 : 0;
      final members = (await group.collection('members').get(_server)).docs;
      final active = {
        for (final doc in members)
          if (doc.data()['standby'] != true) doc.id,
      };
      final readings = cyclesPassed == 0 || active.isEmpty
          ? const <String, int>{}
          : await _completedReadings(group, active, cyclesPassed);
      AppLogger.log('FirestoreMemberRosterDataSource.fetch: success');
      return MemberRosterSnapshot(
        type: type,
        startDate: startDate,
        cyclesPassed: cyclesPassed,
        activeCount: active.length,
        waitlistCount: members.length - active.length,
        members: List.unmodifiable([
          for (final doc in members)
            RosterMemberModel.fromFirestore(
              doc.id,
              doc.data(),
              readings[doc.id] ?? 0,
            ),
        ]),
      );
    } on FirebaseException catch (error) {
      AppLogger.log('FirestoreMemberRosterDataSource.fetch: ${error.code}');
      rethrow;
    } catch (_) {
      AppLogger.log('FirestoreMemberRosterDataSource.fetch: failed');
      rethrow;
    }
  }

  Future<Map<String, int>> _completedReadings(
    DocumentReference<Map<String, dynamic>> group,
    Set<String> active,
    int cyclesPassed,
  ) async {
    final readings = await group.collection('readings').get(_server);
    final counts = <String, int>{};
    for (final doc in readings.docs) {
      final separator = doc.id.indexOf('_');
      if (separator <= 0) continue;
      final cycle = int.tryParse(doc.id.substring(0, separator));
      final owner = doc.id.substring(separator + 1);
      if (cycle == null ||
          cycle < 1 ||
          cycle > cyclesPassed ||
          !active.contains(owner) ||
          doc.data()['doneAt'] is! Timestamp) {
        continue;
      }
      counts.update(owner, (previous) => previous + 1, ifAbsent: () => 1);
    }
    return counts;
  }
}

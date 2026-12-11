import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/auth/session_coordinator.dart';
import '../../../core/utils/app_logger.dart';
import '../../khatma/data/khatma_database.dart';
import '../../khatma/data/khatma_model.dart';
import '../../khatma/data/khatma_remote_data_source.dart';
import '../../khatma/domain/khatma.dart';
import '../domain/home_state.dart';
import 'home_reading_model.dart';
import 'home_remote_data_source.dart';

class FirestoreHomeDataSource implements HomeRemoteDataSource {
  const FirestoreHomeDataSource(this._firestore, this._account, this._sessions);
  final FirebaseFirestore _firestore;
  final KhatmaRemoteDataSource _account;
  final SessionCoordinator _sessions;
  static const _server = GetOptions(source: Source.server);
  static const _timeout = Duration(seconds: 8);

  @override
  String? get uid => _account.uid;

  @override
  Stream<String?> get accountChanges => _account.accountChanges;

  @override
  Future<HomeRemoteSnapshot> fetch(SessionToken session, DateTime now) async {
    try {
      _sessions.validate(session, 'Home membership index request');
      final memberships = await _firestore
          .collection('users')
          .doc(session.uid)
          .collection('memberships')
          .get(_server)
          .timeout(_timeout);
      _sessions.validate(session, 'Home membership index result');
      final results = await Future.wait(
        memberships.docs.map(
          (membership) => _fetchGroup(membership.id, session, now),
        ),
      );
      _sessions.validate(session, 'Home group results');
      AppLogger.log('FirestoreHomeDataSource.fetch: group requests completed');
      return HomeRemoteSnapshot(
        [for (final result in results) ?result.group],
        revoked: {
          for (final result in results)
            if (result.revoked) result.id,
        },
        unavailable: {
          for (final result in results)
            if (result.failed) result.id,
        },
        offline: results.any((result) => result.offline),
        error: results.any((result) => result.failed && !result.offline)
            ? 'تعذّر تحديث بعض الختمات من الخادم.'
            : null,
      );
    } on Exception {
      AppLogger.log('FirestoreHomeDataSource.fetch: failed');
      rethrow;
    }
  }

  Future<_GroupResult> _fetchGroup(
    String id,
    SessionToken session,
    DateTime now,
  ) async {
    try {
      return _GroupResult(
        id,
        group: await _group(id, session, now).timeout(_timeout),
      );
    } on StaleSession {
      rethrow;
    } on FirebaseException catch (error) {
      AppLogger.log('FirestoreHomeDataSource.fetchGroup: ${error.code}');
      if (error.code == 'permission-denied') {
        return _GroupResult(id, revoked: true);
      }
      return _GroupResult(id, failed: true, offline: isHomeOffline(error));
    } on TimeoutException {
      return _GroupResult(id, failed: true, offline: true);
    } on TypeError {
      AppLogger.log('FirestoreHomeDataSource.fetchGroup: invalid data');
      return _GroupResult(id, failed: true);
    } on Exception {
      AppLogger.log('FirestoreHomeDataSource.fetchGroup: failed');
      return _GroupResult(id, failed: true);
    }
  }

  Future<HomeRemoteGroup?> _group(
    String id,
    SessionToken session,
    DateTime now,
  ) async {
    final uid = session.uid;
    _sessions.validate(session, 'Home group document request');
    final ref = _firestore.collection('khatmas').doc(id);
    final group = await ref.get(_server);
    _sessions.validate(session, 'Home group document result');
    if (!group.exists) return null;
    final khatma = KhatmaModel.fromFirestore(id, group.data()!);
    final member = (await ref.collection('members').doc(uid).get(_server))
        .data();
    _sessions.validate(session, 'Home group member result');
    if (member == null) return null;
    final slots = <String, int>{};
    final slotDocs = await ref.collection('slots').get(_server);
    _sessions.validate(session, 'Home group slots result');
    for (final doc in slotDocs.docs) {
      final slot = int.tryParse(doc.id);
      final owner = doc.data()['uid'];
      if (slot != null &&
          slot >= 0 &&
          slot < Khatma.maxMembers &&
          owner is String) {
        slots[owner] = slot;
      }
    }
    final slot = slots[uid];
    if (slot == null) return null;
    final cycle = HomeCycle.at(khatma, now).number;
    return (
      khatma: khatma,
      member: KhatmaMember(
        khatmaId: id,
        uid: uid,
        slot: slot,
        displayName: member['displayName'] as String? ?? '',
        role: member['role'] as String? ?? 'member',
        standby: member['standby'] as bool? ?? false,
      ),
      cycle: cycle,
      readings: cycle == 0
          ? <HomeReading>[]
          : await _readings(ref, cycle, slots, khatma.schedule != null),
    );
  }

  Future<List<HomeReading>> _readings(
    DocumentReference<Map<String, dynamic>> group,
    int cycle,
    Map<String, int> slots,
    bool bySeat,
  ) async {
    final assignments = {
      for (final entry in slots.entries)
        (bySeat
                ? HomeReadingModel.assignmentId(cycle, entry.value)
                : HomeReadingModel.legacyId(cycle, entry.key)):
            entry,
    };
    final ids = assignments.keys.toList();
    final batches = await Future.wait([
      for (var start = 0; start < ids.length; start += 10)
        group
            .collection('readings')
            .where(
              FieldPath.documentId,
              whereIn: ids.skip(start).take(10).toList(),
            )
            .get(_server),
    ]);
    return [
      for (final batch in batches)
        for (final doc in batch.docs)
          if (doc.data()['doneAt'] is Timestamp &&
              doc.data()['juz'] is int &&
              (!bySeat || doc.data()['uid'] is String))
            HomeReadingModel.fromFirestore(
              khatmaId: group.id,
              assignmentId: doc.id,
              cycle: cycle,
              uid: bySeat
                  ? doc.data()['uid'] as String
                  : assignments[doc.id]!.key,
              slot: assignments[doc.id]!.value,
              data: doc.data(),
            ),
    ];
  }

  @override
  Future<void> syncReading(SessionToken session, HomeReading reading) async {
    _sessions.validate(session, 'Home reading transaction request');
    if (session.uid != reading.uid) throw const StaleSession();
    final ref = _firestore
        .collection('khatmas')
        .doc(reading.khatmaId)
        .collection('readings')
        .doc(reading.assignmentId);
    try {
      await _firestore.runTransaction((transaction) async {
        _sessions.validate(session, 'Home reading transaction attempt');
        final existing = await transaction.get(ref);
        _sessions.validate(session, 'Home reading transaction lookup');
        if (!existing.exists) {
          transaction.set(ref, HomeReadingModel.toFirestore(reading));
        }
      }, timeout: const Duration(seconds: 8));
      AppLogger.log('FirestoreHomeDataSource.syncReading: success');
    } on FirebaseException catch (error) {
      AppLogger.log('FirestoreHomeDataSource.syncReading: ${error.code}');
      rethrow;
    }
  }
}

class _GroupResult {
  const _GroupResult(
    this.id, {
    this.group,
    this.revoked = false,
    this.failed = false,
    this.offline = false,
  });

  final String id;
  final HomeRemoteGroup? group;
  final bool revoked;
  final bool failed;
  final bool offline;
}

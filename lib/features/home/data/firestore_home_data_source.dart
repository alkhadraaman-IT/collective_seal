import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/auth/session_coordinator.dart';
import '../../../core/errors/failure.dart';
import '../../../core/utils/app_logger.dart';
import '../../khatma/data/khatma_database.dart';
import '../../khatma/data/khatma_model.dart';
import '../../khatma/data/khatma_remote_data_source.dart';
import '../../khatma/domain/khatma.dart';
import '../../wird/data/firestore_help_requests.dart';
import '../../wird/domain/help_requests.dart';
import '../domain/home_state.dart';
import 'home_reading_model.dart';
import 'home_remote_data_source.dart';

class FirestoreHomeDataSource
    implements
        HomeRemoteDataSource,
        HomeCycleReadingsSource,
        VolunteerRemoteDataSource {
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
        vacancies: {for (final result in results) result.id: ?result.vacancies},
        revoked: {
          for (final result in results)
            if (result.revoked) result.id,
        },
        unavailable: {
          for (final result in results)
            if (result.failed) result.id,
        },
        offline: results.any((result) => result.offline),
        error:
            results.any(
              (result) =>
                  (result.failed || result.vacancyError) && !result.offline,
            )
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
      final result = await _group(id, session, now).timeout(_timeout);
      return result;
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

  Future<_GroupResult> _group(
    String id,
    SessionToken session,
    DateTime now,
  ) async {
    final uid = session.uid;
    _sessions.validate(session, 'Home group document request');
    final ref = _firestore.collection('khatmas').doc(id);
    final group = await ref.get(_server);
    _sessions.validate(session, 'Home group document result');
    if (!group.exists) return _GroupResult(id);
    final khatma = KhatmaModel.fromFirestore(id, group.data()!);
    final member = (await ref.collection('members').doc(uid).get(_server))
        .data();
    _sessions.validate(session, 'Home group member result');
    if (member == null) return _GroupResult(id);
    final slots = <String, int>{};
    final slotDocs = await ref.collection('slots').get(_server);
    _sessions.validate(session, 'Home group slots result');
    for (final doc in slotDocs.docs) {
      final slot = int.tryParse(doc.id);
      final owner = _seatOwner(doc.data());
      if (slot != null &&
          slot >= 0 &&
          slot < Khatma.maxMembers &&
          owner != null) {
        slots[owner] = slot;
      }
    }
    final slot = slots[uid];
    if (slot == null) return _GroupResult(id);
    final cycle = HomeCycle.at(khatma, now).number;
    final remoteGroup = (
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
          : await _readings(ref, cycle, khatma.schedule == null),
    );
    if (cycle == 0) return _GroupResult(id, group: remoteGroup);
    try {
      final vacancies = await _vacancies(
        ref,
        session,
        cycle,
        slots.values.toSet(),
      );
      return _GroupResult(id, group: remoteGroup, vacancies: vacancies);
    } on FirebaseException catch (error) {
      return _GroupResult(
        id,
        group: remoteGroup,
        offline: isHomeOffline(error),
        vacancyError: true,
      );
    }
  }

  Future<List<VacantAssignment>> _vacancies(
    DocumentReference<Map<String, dynamic>> group,
    SessionToken session,
    int cycle,
    Set<int> occupied,
  ) async {
    final assignments = group.collection('assignments');
    final docs = await assignments
        .where('cycle', isEqualTo: cycle)
        .get(_server);
    final stored = {for (final doc in docs.docs) doc.id: doc.data()};
    final missing = [
      for (var slot = 1; slot < Khatma.maxMembers; slot++)
        if (!occupied.contains(slot) &&
            !stored.containsKey(HomeReadingModel.assignmentId(cycle, slot)))
          slot,
    ];
    // Keep each transaction below the rules' document access limit.
    const batchSize = 8;
    final batches = await Future.wait([
      for (var start = 0; start < missing.length; start += batchSize)
        _createVacancies(
          group,
          session,
          cycle,
          missing.skip(start).take(batchSize),
        ),
    ]);
    for (final batch in batches) {
      stored.addAll(batch);
    }
    return [
      for (var slot = 1; slot < Khatma.maxMembers; slot++)
        if (occupied.contains(slot) ||
            stored.containsKey(HomeReadingModel.assignmentId(cycle, slot)))
          VacantAssignment(
            khatmaId: group.id,
            cycle: cycle,
            slot: slot,
            readerUid:
                stored[HomeReadingModel.assignmentId(cycle, slot)]?['readerUid']
                    as String?,
            isVacant: !occupied.contains(slot),
          ),
    ];
  }

  Future<Map<String, Map<String, dynamic>>> _createVacancies(
    DocumentReference<Map<String, dynamic>> group,
    SessionToken session,
    int cycle,
    Iterable<int> slots,
  ) => _firestore.runTransaction((transaction) async {
    _sessions.validate(session, 'Vacancy reconciliation attempt');
    final assignments = group.collection('assignments');
    final existing = <String, Map<String, dynamic>>{};
    final writes =
        <DocumentReference<Map<String, dynamic>>, Map<String, dynamic>>{};
    final seats = await Future.wait(
      slots.map((slot) async {
        final ref = assignments.doc(HomeReadingModel.assignmentId(cycle, slot));
        final seat = await transaction.get(
          group.collection('slots').doc('$slot'),
        );
        final vacancy = await transaction.get(ref);
        return (slot: slot, ref: ref, seat: seat, vacancy: vacancy);
      }),
    );
    for (final (:slot, :ref, :seat, :vacancy) in seats) {
      if (_seatOwner(seat.data()) != null) continue;
      final data = vacancy.data() ?? _vacancyData(cycle, slot);
      existing[ref.id] = data;
      if (!vacancy.exists) writes[ref] = data;
    }
    _sessions.validate(session, 'Vacancy reconciliation writes');
    for (final write in writes.entries) {
      transaction.set(write.key, write.value);
    }
    return existing;
  }, timeout: _timeout);

  static String? _seatOwner(Map<String, dynamic>? data) {
    final owner = data?['uid'];
    return owner is String && owner.isNotEmpty ? owner : null;
  }

  static Map<String, dynamic> _vacancyData(int cycle, int slot) => {
    'cycle': cycle,
    'slot': slot,
    'juz': HomeCycle.juzForAssignment(cycle, slot),
    'uid': null,
    'readerUid': null,
    'status': 'شاغر',
  };

  @override
  Future<VacantAssignment> claimVacancy(
    SessionToken session,
    String khatmaId,
    int cycle,
    int slot,
    DateTime Function() clock,
  ) async {
    if (slot < 1 || slot >= Khatma.maxMembers) throw _occupied;
    final group = _firestore.collection('khatmas').doc(khatmaId);
    final id = HomeReadingModel.assignmentId(cycle, slot);
    final ref = group.collection('assignments').doc(id);
    return _firestore.runTransaction((transaction) async {
      _sessions.validate(session, 'Volunteer claim attempt');
      final groupData = (await transaction.get(group)).data();
      final member = await transaction.get(
        group.collection('members').doc(session.uid),
      );
      final seat = await transaction.get(
        group.collection('slots').doc('$slot'),
      );
      final vacancy = (await transaction.get(ref)).data();
      final reading = await transaction.get(
        group.collection('readings').doc(id),
      );
      _sessions.validate(session, 'Volunteer claim lookup');
      if (groupData == null || !member.exists) throw _occupied;
      final khatma = KhatmaModel.fromFirestore(group.id, groupData);
      if (cycle < 1 || HomeCycle.at(khatma, clock()).number != cycle) {
        throw const Failure('تغيّرت الدورة. حاول مجددًا.');
      }
      if (_seatOwner(seat.data()) != null ||
          vacancy?['uid'] != null ||
          vacancy?['status'] != 'شاغر') {
        throw _occupied;
      }
      final reader = vacancy?['readerUid'];
      if (reader != session.uid) {
        if (reader != null ||
            reading.data()?['doneAt'] is Timestamp ||
            (khatma.schedule == null &&
                await _legacySlotDone(group, cycle, slot))) {
          throw _occupied;
        }
        if (HomeCycle.at(khatma, clock()).number != cycle) {
          throw const Failure('تغيّرت الدورة. حاول مجددًا.');
        }
        _sessions.validate(session, 'Volunteer claim write');
        transaction.update(ref, {'readerUid': session.uid});
      }
      return VacantAssignment(
        khatmaId: khatmaId,
        cycle: cycle,
        slot: slot,
        readerUid: session.uid,
        isVacant: true,
      );
    }, timeout: _timeout);
  }

  static const _occupied = Failure('هذا الجزء غير متاح للتطوع الآن.');

  Query<Map<String, dynamic>> _legacyReadings(
    DocumentReference<Map<String, dynamic>> group,
    int cycle,
  ) => group
      .collection('readings')
      .orderBy(FieldPath.documentId)
      .startAt(['${cycle}_'])
      .endBefore(['$cycle`']);

  Future<bool> _legacySlotDone(
    DocumentReference<Map<String, dynamic>> group,
    int cycle,
    int slot,
  ) async {
    final juz = HomeCycle.juzForAssignment(cycle, slot);
    final legacy = await _legacyReadings(group, cycle).get(_server);
    return legacy.docs.any(
      (doc) => doc.data()['doneAt'] is Timestamp && doc.data()['juz'] == juz,
    );
  }

  Future<List<HomeReading>> _readings(
    DocumentReference<Map<String, dynamic>> group,
    int cycle,
    bool includeLegacy,
  ) async {
    final assignments = {
      for (var slot = 0; slot < Khatma.maxMembers; slot++)
        HomeReadingModel.assignmentId(cycle, slot): slot,
    };
    final ids = assignments.keys.toList();
    final batches = await Future.wait([
      if (includeLegacy) _legacyReadings(group, cycle).get(_server),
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
          if (doc.data()['doneAt'] is Timestamp)
            if (doc.data()['juz'] case final int juz
                when juz >= 1 && juz <= Khatma.maxMembers)
              HomeReadingModel.fromFirestore(
                khatmaId: group.id,
                assignmentId: doc.id,
                cycle: cycle,
                uid: assignments.containsKey(doc.id)
                    ? (doc.data()['uid'] ?? doc.data()['readerUid']) as String?
                    : doc.id.substring('${cycle}_'.length),
                slot: assignments[doc.id] ?? (juz - cycle) % Khatma.maxMembers,
                data: doc.data(),
              ),
    ];
  }

  @override
  Future<List<HomeReading>> fetchCycleReadings(
    SessionToken session,
    String khatmaId,
    int cycle,
  ) async {
    _sessions.validate(session, 'Home cycle readings request');
    final ref = _firestore.collection('khatmas').doc(khatmaId);
    final group = await ref.get(_server).timeout(_timeout);
    _sessions.validate(session, 'Home cycle group result');
    final khatma = KhatmaModel.fromFirestore(khatmaId, group.data()!);
    return _readings(ref, cycle, khatma.schedule == null).timeout(_timeout);
  }

  @override
  Future<void> syncReading(SessionToken session, HomeReading reading) async {
    _sessions.validate(session, 'Home reading transaction request');
    if (session.uid != reading.uid) throw const StaleSession();
    final group = _firestore.collection('khatmas').doc(reading.khatmaId);
    final ref = group.collection('readings').doc(reading.assignmentId);
    final assignmentId = HomeReadingModel.assignmentId(
      reading.cycle,
      reading.slot,
    );
    try {
      await _firestore.runTransaction((transaction) async {
        _sessions.validate(session, 'Home reading transaction attempt');
        final existing = await transaction.get(ref);
        final member = await transaction.get(
          group.collection('members').doc(session.uid),
        );
        final seat = await transaction.get(
          group.collection('slots').doc('${reading.slot}'),
        );
        final vacancy = (await transaction.get(
          group.collection('assignments').doc(assignmentId),
        )).data();
        _sessions.validate(session, 'Home reading transaction lookup');
        if (existing.exists) return;
        final volunteer =
            vacancy?['readerUid'] == session.uid &&
            reading.assignmentId == assignmentId;
        if (!member.exists ||
            (!volunteer &&
                (vacancy?['readerUid'] != null ||
                    _seatOwner(seat.data()) != session.uid))) {
          throw FirebaseException(
            plugin: 'cloud_firestore',
            code: 'permission-denied',
          );
        }
        if (!volunteer && member.data()?['standby'] != true) {
          final help = FirestoreHelpRequests.requestRef(group, assignmentId);
          final request = (await transaction.get(help)).data();
          _sessions.validate(session, 'Home reading and help request write');
          if (request?['requesterId'] == session.uid &&
              (request?['status'] == HelpStatus.open.name ||
                  request?['status'] == HelpStatus.claimed.name)) {
            transaction.update(help, {'status': HelpStatus.canceled.name});
          }
        }
        transaction.set(
          ref,
          HomeReadingModel.toFirestore(reading, volunteer: volunteer),
        );
      }, timeout: _timeout);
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
    this.vacancies,
    this.vacancyError = false,
  });

  final String id;
  final HomeRemoteGroup? group;
  final bool revoked;
  final bool failed;
  final bool offline;
  final List<VacantAssignment>? vacancies;
  final bool vacancyError;
}

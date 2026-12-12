import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/auth/session_coordinator.dart';
import '../../../core/errors/failure.dart';
import '../../home/data/home_reading_model.dart';
import '../../khatma/data/khatma_model.dart';
import '../../khatma/domain/khatma.dart';
import '../../khatma/domain/khatma_cycle.dart';
import '../domain/help_requests.dart';
import '../domain/wird_use_cases.dart';

typedef _Document = DocumentReference<Map<String, dynamic>>;
typedef _Snapshot = QuerySnapshot<Map<String, dynamic>>;

const helpUnavailable = Failure('هذا الطلب غير متاح الآن.');

abstract interface class HelpRequestsRemoteDataSource {
  Stream<HelpFeed?> watch(WirdKey key, SessionToken session);
  Future<void> create(WirdKey key, int juz, SessionToken session);
  Future<void> claim(WirdKey key, HelpRequest request, SessionToken session);
  Future<void> fulfill(WirdKey key, HelpRequest request, SessionToken session);
}

class FirestoreHelpRequests implements HelpRequestsRemoteDataSource {
  FirestoreHelpRequests(
    this._firestore,
    this._sessions, {
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final FirebaseFirestore _firestore;
  final SessionCoordinator _sessions;
  final DateTime Function() _clock;
  static const _timeout = Duration(seconds: 8);

  _Document _group(WirdKey key) =>
      _firestore.collection('khatmas').doc(key.khatmaId);

  static DocumentReference<Map<String, dynamic>> requestRef(
    DocumentReference<Map<String, dynamic>> group,
    String assignmentId,
  ) => group.collection('helpRequests').doc(assignmentId);

  static int? _activeSlot(Map<String, dynamic>? member) {
    final slot = member?['slot'];
    return member?['standby'] != true &&
            slot is int &&
            slot >= 0 &&
            slot < Khatma.maxMembers
        ? slot
        : null;
  }

  static HelpRequest? _parse(String id, Map<String, dynamic>? data) {
    if (data
        case {
          'cycle': final int cycle,
          'juz': final int juz,
          'requesterId': final String requester,
          'status': final String status,
          'claimerId': final String? claimer,
        }
        when cycle > 0 &&
            juz >= 1 &&
            juz <= Khatma.maxMembers &&
            requester.isNotEmpty &&
            id == HomeReadingModel.assignmentId(cycle, _slot(cycle, juz))) {
      final parsedStatus = HelpStatus.values
          .where((value) => value.name == status)
          .firstOrNull;
      if (parsedStatus != null) {
        return (
          assignmentId: id,
          cycle: cycle,
          juz: juz,
          requesterId: requester,
          status: parsedStatus,
          claimerId: claimer,
        );
      }
    }
    return null;
  }

  static int _slot(int cycle, int juz) => (juz - cycle) % Khatma.maxMembers;

  @override
  Stream<HelpFeed?> watch(WirdKey key, SessionToken session) => Stream.multi((
    output,
  ) {
    final group = _group(key);
    _Snapshot? requests;
    _Snapshot? members;
    _Snapshot? seats;
    var ended = false;
    void emit() {
      if (ended) return;
      final memberDocs = members;
      final seatDocs = seats;
      final requestDocs = requests;
      if (!_sessions.allows(session, 'Help feed') ||
          memberDocs == null ||
          seatDocs == null ||
          requestDocs == null) {
        output.add(null);
        return;
      }
      final owners = {
        for (final seat in seatDocs.docs) seat.id: seat.data()['uid'],
      };
      final activeMembers = {
        for (final doc in memberDocs.docs)
          if (_activeSlot(doc.data()) case final slot?
              when owners['$slot'] == doc.id)
            doc.id: doc.data(),
      };
      if (!activeMembers.containsKey(key.uid)) {
        output.add(null);
        return;
      }
      final entries = <HelpFeedEntry>[];
      HelpStatus? ownStatus;
      for (final doc in requestDocs.docs) {
        final request = _parse(doc.id, doc.data());
        if (request == null ||
            request.cycle != key.cycle ||
            owners['${_slot(request.cycle, request.juz)}'] !=
                request.requesterId) {
          continue;
        }
        if (request.requesterId == key.uid) {
          ownStatus = request.status;
          continue;
        }
        final requester = activeMembers[request.requesterId];
        if (requester != null &&
            ((request.status == HelpStatus.open && request.claimerId == null) ||
                (request.status == HelpStatus.claimed &&
                    request.claimerId == key.uid))) {
          final name = requester['displayName'];
          entries.add((
            request: request,
            requesterName: name is String && name.trim().isNotEmpty
                ? name
                : 'عضو في الختمة',
          ));
        }
      }
      entries.sort((a, b) => a.request.juz.compareTo(b.request.juz));
      output.add((ownStatus: ownStatus, entries: List.unmodifiable(entries)));
    }

    StreamSubscription<_Snapshot> listen(
      Query<Map<String, dynamic>> query,
      void Function(_Snapshot?) setSnapshot,
    ) => query
        .snapshots(includeMetadataChanges: true)
        .listen(
          (snapshot) {
            setSnapshot(
              snapshot.metadata.isFromCache ||
                      snapshot.metadata.hasPendingWrites
                  ? null
                  : snapshot,
            );
            emit();
          },
          onError: (Object error, StackTrace stack) {
            if (ended) return;
            ended = true;
            output.add(null);
            output.addError(error, stack);
            output.close();
          },
        );

    final subscriptions = [
      listen(
        group.collection('helpRequests').where('cycle', isEqualTo: key.cycle),
        (value) => requests = value,
      ),
      listen(group.collection('members'), (value) => members = value),
      listen(group.collection('slots'), (value) => seats = value),
    ];
    final account = _sessions.sessions.listen((token) {
      if (!ended && !identical(token, session)) {
        ended = true;
        output.add(null);
        output.close();
      }
    });
    output.onCancel = () async {
      ended = true;
      await Future.wait([
        account.cancel(),
        for (final subscription in subscriptions) subscription.cancel(),
      ]);
    };
  });

  @override
  Future<void> create(WirdKey key, int juz, SessionToken session) => _change(
    key,
    juz,
    key.uid,
    session,
    (transaction, ref, existing, reading) {
      if (existing != null) return;
      if (reading.exists) throw helpUnavailable;
      transaction.set(ref, {
        'cycle': key.cycle,
        'juz': juz,
        'requesterId': key.uid,
        'status': HelpStatus.open.name,
        'claimerId': null,
        'createdAt': FieldValue.serverTimestamp(),
      });
    },
  );

  @override
  Future<void> claim(WirdKey key, HelpRequest request, SessionToken session) =>
      _change(key, request.juz, request.requesterId, session, (
        transaction,
        ref,
        existing,
        reading,
      ) {
        if (reading.exists ||
            existing == null ||
            key.uid == existing.requesterId) {
          throw helpUnavailable;
        }
        if (existing.status == HelpStatus.claimed &&
            existing.claimerId == key.uid) {
          return;
        }
        if (existing.status != HelpStatus.open || existing.claimerId != null) {
          throw helpUnavailable;
        }
        transaction.update(ref, {
          'status': HelpStatus.claimed.name,
          'claimerId': key.uid,
        });
      });

  @override
  Future<void> fulfill(
    WirdKey key,
    HelpRequest request,
    SessionToken session,
  ) => _change(key, request.juz, request.requesterId, session, (
    transaction,
    ref,
    existing,
    reading,
  ) {
    if (existing == null ||
        existing.claimerId != key.uid ||
        existing.requesterId == key.uid) {
      throw helpUnavailable;
    }
    if (existing.status == HelpStatus.fulfilled && reading.exists) return;
    if (existing.status != HelpStatus.claimed || reading.exists) {
      throw helpUnavailable;
    }
    transaction.set(reading.reference, {
      'cycle': key.cycle,
      'slot': _slot(key.cycle, request.juz),
      'juz': request.juz,
      'uid': existing.requesterId,
      'readerUid': key.uid,
      'substituteFor': existing.requesterId,
      'doneAt': FieldValue.serverTimestamp(),
      'note': '',
    });
    transaction.update(ref, {'status': HelpStatus.fulfilled.name});
  });

  Future<void> _change(
    WirdKey key,
    int juz,
    String requesterId,
    SessionToken session,
    void Function(
      Transaction,
      _Document,
      HelpRequest?,
      DocumentSnapshot<Map<String, dynamic>>,
    )
    apply,
  ) {
    if (session.uid != key.uid ||
        key.cycle < 1 ||
        juz < 1 ||
        juz > Khatma.maxMembers) {
      throw helpUnavailable;
    }
    final group = _group(key);
    final slot = _slot(key.cycle, juz);
    final assignmentId = HomeReadingModel.assignmentId(key.cycle, slot);
    final ref = requestRef(group, assignmentId);
    return _firestore.runTransaction((transaction) async {
      _sessions.validate(session, 'Help transaction start');
      final groupData = (await transaction.get(group)).data();
      if (groupData == null) throw helpUnavailable;
      final khatma = KhatmaModel.fromFirestore(group.id, groupData);
      if (KhatmaCycle.at(khatma, _clock()).number != key.cycle) {
        throw helpUnavailable;
      }

      final members = group.collection('members');
      final slots = group.collection('slots');
      final requester = (await transaction.get(members.doc(requesterId)))
          .data();
      final seat = (await transaction.get(slots.doc('$slot'))).data();
      if (_activeSlot(requester) != slot || seat?['uid'] != requesterId) {
        throw helpUnavailable;
      }
      if (key.uid != requesterId) {
        final helper = (await transaction.get(members.doc(key.uid))).data();
        final helperSlot = _activeSlot(helper);
        if (helperSlot == null ||
            (await transaction.get(slots.doc('$helperSlot'))).data()?['uid'] !=
                key.uid) {
          throw helpUnavailable;
        }
      }
      final vacancy = (await transaction.get(
        group.collection('assignments').doc(assignmentId),
      )).data();
      if (vacancy?['readerUid'] != null) throw helpUnavailable;
      final stored = await transaction.get(ref);
      final existing = _parse(ref.id, stored.data());
      if (stored.exists &&
          (existing == null ||
              existing.requesterId != requesterId ||
              existing.juz != juz)) {
        throw helpUnavailable;
      }
      final readings = group.collection('readings');
      var reading = await transaction.get(readings.doc(assignmentId));
      if (khatma.schedule == null && !reading.exists) {
        reading = await transaction.get(
          readings.doc(HomeReadingModel.legacyId(key.cycle, requesterId)),
        );
      }
      if (KhatmaCycle.at(khatma, _clock()).number != key.cycle) {
        throw helpUnavailable;
      }
      _sessions.validate(session, 'Help transaction write');
      apply(transaction, ref, existing, reading);
    }, timeout: _timeout);
  }
}

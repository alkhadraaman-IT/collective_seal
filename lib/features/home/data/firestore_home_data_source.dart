import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/utils/app_logger.dart';
import '../../khatma/data/khatma_database.dart';
import '../../khatma/data/khatma_model.dart';
import '../../khatma/data/khatma_remote_data_source.dart';
import '../../khatma/domain/khatma.dart';
import '../domain/home_state.dart';
import 'home_reading_model.dart';
import 'home_remote_data_source.dart';

class FirestoreHomeDataSource implements HomeRemoteDataSource {
  const FirestoreHomeDataSource(this._firestore, this._account);
  final FirebaseFirestore _firestore;
  final KhatmaRemoteDataSource _account;
  static const _server = GetOptions(source: Source.server);

  @override
  String? get uid => _account.uid;

  @override
  Stream<String?> get accountChanges => _account.accountChanges;

  @override
  Future<List<HomeRemoteGroup>> fetch(String uid, DateTime now) async {
    try {
      final memberships = await _firestore
          .collection('users')
          .doc(uid)
          .collection('memberships')
          .get(_server);
      final groups = await Future.wait(
        memberships.docs.map((membership) => _group(membership.id, uid, now)),
      );
      AppLogger.log('FirestoreHomeDataSource.fetch: success');
      return groups.whereType<HomeRemoteGroup>().toList();
    } on TypeError {
      AppLogger.log('FirestoreHomeDataSource.fetch: invalid data');
      throw const FormatException('Invalid Firestore Home snapshot');
    } on Exception {
      AppLogger.log('FirestoreHomeDataSource.fetch: failed');
      rethrow;
    }
  }

  Future<HomeRemoteGroup?> _group(String id, String uid, DateTime now) async {
    final ref = _firestore.collection('khatmas').doc(id);
    final group = await ref.get(_server);
    if (!group.exists) return null;
    final khatma = KhatmaModel.fromFirestore(id, group.data()!);
    final member = (await ref.collection('members').doc(uid).get(_server))
        .data();
    if (member == null) return null;
    final slots = <String, int>{};
    for (final doc in (await ref.collection('slots').get(_server)).docs) {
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
          : await _readings(ref, cycle, slots),
    );
  }

  Future<List<HomeReading>> _readings(
    DocumentReference<Map<String, dynamic>> group,
    int cycle,
    Map<String, int> slots,
  ) async {
    final owners = slots.keys.toList();
    final batches = await Future.wait([
      for (var start = 0; start < owners.length; start += 10)
        group
            .collection('readings')
            .where(
              FieldPath.documentId,
              whereIn: owners
                  .skip(start)
                  .take(10)
                  .map((uid) => HomeReadingModel.documentId(cycle, uid))
                  .toList(),
            )
            .get(_server),
    ]);
    final prefix = '${cycle}_';
    return [
      for (final batch in batches)
        for (final doc in batch.docs)
          if (doc.data()['doneAt'] is Timestamp && doc.data()['juz'] is int)
            HomeReadingModel.fromFirestore(
              khatmaId: group.id,
              cycle: cycle,
              uid: doc.id.substring(prefix.length),
              slot: slots[doc.id.substring(prefix.length)]!,
              data: doc.data(),
            ),
    ];
  }

  @override
  Future<void> syncReading(HomeReading reading) async {
    final ref = _firestore
        .collection('khatmas')
        .doc(reading.khatmaId)
        .collection('readings')
        .doc(HomeReadingModel.documentId(reading.cycle, reading.uid));
    try {
      await _firestore.runTransaction((transaction) async {
        if (uid != reading.uid) {
          throw FirebaseException(
            plugin: 'cloud_firestore',
            code: 'unauthenticated',
          );
        }
        if (!(await transaction.get(ref)).exists) {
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

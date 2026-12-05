import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../core/errors/failure.dart';
import '../../../core/utils/app_logger.dart';
import '../domain/khatma.dart';
import 'khatma_database.dart';
import 'khatma_model.dart';

const genderMismatch = Failure('اختر فئة مطابقة للجنس المسجّل في حسابك.');

abstract interface class KhatmaRemoteDataSource {
  String? get uid;
  Stream<String?> get accountChanges;
  Future<KhatmaProfile> profile(String uid, {required bool cached});
  Future<void> create(KhatmaModel khatma, KhatmaMember creator);
}

class FirestoreKhatmaDataSource implements KhatmaRemoteDataSource {
  const FirestoreKhatmaDataSource(this._firestore, this._auth);

  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  @override
  String? get uid => _auth.currentUser?.uid;

  @override
  Stream<String?> get accountChanges =>
      _auth.authStateChanges().map((user) => user?.uid).distinct();

  DocumentReference<Map<String, dynamic>> _user(String uid) =>
      _firestore.collection('users').doc(uid);

  KhatmaProfile _parseProfile(String uid, Map<String, dynamic>? data) {
    final gender = switch (data?['gender']) {
      'male' => KhatmaGender.male,
      'female' => KhatmaGender.female,
      _ => throw const Failure('أكمل بيانات حسابك قبل إنشاء الختمة.'),
    };
    final name = data?['name'];
    if (name is! String || name.trim().isEmpty) {
      throw const Failure('أكمل بيانات حسابك قبل إنشاء الختمة.');
    }
    return KhatmaProfile(uid: uid, name: name, gender: gender);
  }

  @override
  Future<KhatmaProfile> profile(String uid, {required bool cached}) async {
    try {
      final snapshot = await _user(uid)
          .get(GetOptions(source: cached ? Source.cache : Source.server))
          .timeout(const Duration(seconds: 5));
      final profile = _parseProfile(uid, snapshot.data());
      AppLogger.log('FirestoreKhatmaDataSource.profile: success');
      return profile;
    } on Exception {
      AppLogger.log('FirestoreKhatmaDataSource.profile: failed');
      rethrow;
    }
  }

  @override
  Future<void> create(KhatmaModel khatma, KhatmaMember creator) async {
    final ref = _firestore.collection('khatmas').doc(khatma.id);
    final profileRef = _user(creator.uid);

    try {
      await _firestore.runTransaction((transaction) async {
        final existing = await transaction.get(ref);
        if (existing.exists) {
          final persisted = KhatmaModel.fromFirestore(ref.id, existing.data()!);
          if (persisted.adminId != creator.uid ||
              persisted.joinCode != khatma.joinCode) {
            throw const Failure('تعذّرت المزامنة بسبب تعارض مع ختمة أخرى.');
          }
          return;
        }

        final profile = _parseProfile(
          creator.uid,
          (await transaction.get(profileRef)).data(),
        );
        if (profile.gender != khatma.gender) throw genderMismatch;

        transaction.set(ref, khatma.toFirestore());
        transaction.set(ref.collection('slots').doc('${creator.slot}'), {
          'uid': creator.uid,
        });
        transaction.set(ref.collection('members').doc(creator.uid), {
          'slot': creator.slot,
          'displayName': profile.name,
          'role': creator.role,
          'standby': creator.standby,
        });
        transaction.set(profileRef.collection('memberships').doc(ref.id), {
          'role': creator.role,
          'slot': creator.slot,
        });
      });
      AppLogger.log('FirestoreKhatmaDataSource.create: success');
    } on Exception {
      AppLogger.log('FirestoreKhatmaDataSource.create: failed');
      rethrow;
    }
  }
}

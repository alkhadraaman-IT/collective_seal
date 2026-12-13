import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../core/utils/app_logger.dart';

typedef AccountSession = ({String uid, String? email});

abstract interface class AccountRemoteDataSource {
  AccountSession? get current;
  Stream<AccountSession?> get sessions;
  Future<String?> fetchName(String uid);
  Future<void> signOut();
}

class FirebaseAccountDataSource implements AccountRemoteDataSource {
  const FirebaseAccountDataSource(
    this._auth,
    this._firestore, {
    this.unregisterPush,
  });

  final Future<void> Function(String uid)? unregisterPush;

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  static AccountSession? _session(User? user) =>
      user == null ? null : (uid: user.uid, email: user.email);

  @override
  AccountSession? get current => _session(_auth.currentUser);

  @override
  Stream<AccountSession?> get sessions =>
      _auth.userChanges().map(_session).distinct();

  @override
  Future<String?> fetchName(String uid) async {
    try {
      final profile = await _firestore
          .collection('users')
          .doc(uid)
          .get(const GetOptions(source: Source.server))
          .timeout(const Duration(seconds: 8));
      final name = profile.data()?['name'];
      AppLogger.log('FirebaseAccountDataSource.fetchName: success');
      return name is String && name.trim().isNotEmpty ? name.trim() : null;
    } on Exception {
      AppLogger.log('FirebaseAccountDataSource.fetchName: failed');
      rethrow;
    }
  }

  @override
  Future<void> signOut() async {
    final uid = _auth.currentUser?.uid;
    if (uid != null) await unregisterPush?.call(uid);
    if (_auth.currentUser?.uid == uid) await _auth.signOut();
  }
}

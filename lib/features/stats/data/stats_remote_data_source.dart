import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../core/utils/app_logger.dart';
import '../domain/stats_state.dart';
import 'stats_history_cache.dart';

abstract interface class StatsRemoteDataSource {
  String? get uid;
  Stream<String?> get accounts;
  Future<StatsHistory> fetch(String uid);
}

class FirestoreStatsDataSource implements StatsRemoteDataSource {
  const FirestoreStatsDataSource(this._firestore, this._auth);

  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  @override
  String? get uid => _auth.currentUser?.uid;

  @override
  Stream<String?> get accounts =>
      _auth.authStateChanges().map((user) => user?.uid);

  @override
  Future<StatsHistory> fetch(String uid) async {
    try {
      final result = await _firestore
          .collection('users')
          .doc(uid)
          .collection('statsHistory')
          .get(const GetOptions(source: Source.server));
      final assignments = <StatsAssignmentKey, StatsAssignment>{};
      final inferredAssignments = <StatsAssignmentKey, StatsAssignment>{};
      final readings = <StatsReadingKey, StatsReading>{};
      var complete = false;
      for (final doc in result.docs) {
        final data = doc.data();
        if (doc.id == 'coverage') {
          complete = data['complete'] == true;
          continue;
        }
        final key = _assignmentKey(data);
        switch (data['kind']) {
          case 'assignment':
            assignments[key] = StatsAssignment(key, _date(data['deadline']));
          case 'reading':
            final readingId = data['readingId'];
            if (readingId is! String || readingId.isEmpty) {
              throw const FormatException();
            }
            final readingKey = (khatmaId: key.khatmaId, id: readingId);
            readings[readingKey] = StatsReading(
              readingKey,
              key,
              _date(data['doneAt']),
            );
            if (data['deadline'] case final Timestamp deadline) {
              inferredAssignments[key] = StatsAssignment(
                key,
                deadline.toDate(),
              );
            }
          default:
            throw const FormatException();
        }
      }
      AppLogger.log('FirestoreStatsDataSource.fetch: success');
      return (
        assignments: {...inferredAssignments, ...assignments}.values.toList(),
        readings: readings.values.toList(),
        complete: complete,
      );
    } on FirebaseException catch (error) {
      AppLogger.log('FirestoreStatsDataSource.fetch: ${error.code}');
      rethrow;
    } on FormatException {
      AppLogger.log('FirestoreStatsDataSource.fetch: invalid history');
      rethrow;
    }
  }

  StatsAssignmentKey _assignmentKey(Map<String, dynamic> data) {
    final khatmaId = data['khatmaId'];
    final cycle = data['cycle'];
    final substituteFor = data['substituteFor'];
    if (khatmaId is! String ||
        khatmaId.isEmpty ||
        cycle is! int ||
        cycle < 1 ||
        (substituteFor != null &&
            (substituteFor is! String || substituteFor.isEmpty))) {
      throw const FormatException();
    }
    return (
      khatmaId: khatmaId,
      cycle: cycle,
      substituteFor: substituteFor as String?,
    );
  }

  DateTime _date(Object? value) {
    if (value is! Timestamp) throw const FormatException();
    return value.toDate();
  }
}

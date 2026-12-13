import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/auth/session_coordinator.dart';
import '../../khatma/data/khatma_database.dart';
import '../../khatma/data/khatma_model.dart';

typedef HomeRemoteGroup = ({
  KhatmaModel khatma,
  KhatmaMember member,
  int cycle,
  List<HomeReading> readings,
});

class HomeRemoteSnapshot {
  const HomeRemoteSnapshot(
    this.groups, {
    this.vacancies = const {},
    this.revoked = const {},
    this.unavailable = const {},
    this.offline = false,
    this.error,
  });

  final List<HomeRemoteGroup> groups;
  final Map<String, List<VacantAssignment>> vacancies;
  final Set<String> revoked;
  final Set<String> unavailable;
  final bool offline;
  final String? error;
}

abstract interface class HomeRemoteDataSource {
  String? get uid;
  Stream<String?> get accountChanges;
  Future<HomeRemoteSnapshot> fetch(SessionToken session, DateTime now);
  Future<void> syncReading(SessionToken session, HomeReading reading);
}

abstract interface class HomeCycleReadingsSource {
  Future<List<HomeReading>> fetchCycleReadings(
    SessionToken session,
    String khatmaId,
    int cycle,
  );
}

abstract interface class VolunteerRemoteDataSource {
  Future<VacantAssignment> claimVacancy(
    SessionToken session,
    String khatmaId,
    int cycle,
    int slot,
    DateTime Function() clock,
  );
}

bool isHomeOffline(FirebaseException error) => const {
  'unavailable',
  'deadline-exceeded',
  'network-request-failed',
}.contains(error.code);

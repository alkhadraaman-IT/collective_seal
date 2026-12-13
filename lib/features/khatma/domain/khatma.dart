import 'package:equatable/equatable.dart';

import '../../prayer_reminder/domain/prayer_settings.dart';
import 'khatma_schedule.dart';

enum KhatmaType {
  daily(1),
  weekly(7),
  monthly(30);

  const KhatmaType(this.cycleDays);
  final int cycleDays;
}

enum KhatmaGender { male, female }

enum KhatmaSync { pending, synced, rejected }

class Khatma extends Equatable {
  const Khatma({
    required this.id,
    required this.name,
    required this.type,
    required this.gender,
    required this.adminId,
    required this.startDate,
    required this.joinCode,
    required this.sync,
    this.schedule,
    this.pinnedNote,
    this.syncError,
  });

  static const maxMembers = 30;
  static const creatorSlot = 0;
  static const creatorRole = 'admin';

  final String id;
  final String name;
  final KhatmaType type;
  final KhatmaGender gender;
  final String adminId;
  final DateTime startDate;
  final KhatmaSchedule? schedule;
  final String joinCode;
  final KhatmaSync sync;
  final String? pinnedNote;
  final String? syncError;

  @override
  List<Object?> get props => [
    id,
    name,
    type,
    gender,
    adminId,
    startDate,
    schedule,
    joinCode,
    sync,
    pinnedNote,
    syncError,
  ];
}

class KhatmaDraft extends Equatable {
  const KhatmaDraft({
    required this.name,
    required this.type,
    required this.gender,
    required this.startDate,
    required this.city,
  });

  final String name;
  final KhatmaType type;
  final KhatmaGender gender;
  final DateTime startDate;
  final PrayerPlace city;

  @override
  List<Object?> get props => [name, type, gender, startDate, city];
}

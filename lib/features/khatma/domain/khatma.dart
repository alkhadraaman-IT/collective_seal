import 'package:equatable/equatable.dart';

enum KhatmaType { daily, weekly, monthly }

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
  });

  final String name;
  final KhatmaType type;
  final KhatmaGender gender;
  final DateTime startDate;

  @override
  List<Object?> get props => [name, type, gender, startDate];
}

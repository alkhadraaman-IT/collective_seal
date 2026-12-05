import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drift/drift.dart';

import '../domain/khatma.dart';
import 'khatma_database.dart';

class KhatmaModel extends Khatma {
  const KhatmaModel({
    required super.id,
    required super.name,
    required super.type,
    required super.gender,
    required super.adminId,
    required super.startDate,
    required super.joinCode,
    super.sync = KhatmaSync.pending,
    super.pinnedNote,
    super.syncError,
  });

  factory KhatmaModel.fromDrift(KhatmasTableData row) => KhatmaModel(
    id: row.id,
    name: row.name,
    type: row.type,
    gender: row.gender,
    adminId: row.adminId,
    startDate: row.startDate.toUtc(),
    joinCode: row.joinCode,
    pinnedNote: row.pinnedNote,
    sync: row.sync,
    syncError: row.syncError,
  );

  factory KhatmaModel.fromFirestore(String id, Map<String, dynamic> data) =>
      KhatmaModel(
        id: id,
        name: data['name'] as String,
        type: KhatmaType.values.byName(data['type'] as String),
        gender: KhatmaGender.values.byName(data['gender'] as String),
        adminId: data['adminId'] as String,
        startDate: (data['startDate'] as Timestamp).toDate().toUtc(),
        joinCode: data['joinCode'] as String,
        pinnedNote: data['pinnedNote'] as String?,
        sync: KhatmaSync.synced,
      );

  KhatmasTableCompanion toDrift() => KhatmasTableCompanion.insert(
    id: id,
    name: name,
    type: type,
    gender: gender,
    adminId: adminId,
    startDate: startDate,
    joinCode: joinCode,
    maxMembers: Khatma.maxMembers,
    pinnedNote: Value(pinnedNote),
    sync: sync,
    syncError: Value(syncError),
  );

  Map<String, Object?> toFirestore() => {
    'name': name,
    'type': type.name,
    'gender': gender.name,
    'adminId': adminId,
    'startDate': Timestamp.fromDate(startDate),
    'joinCode': joinCode,
    'pinnedNote': pinnedNote,
    'maxMembers': Khatma.maxMembers,
  };
}

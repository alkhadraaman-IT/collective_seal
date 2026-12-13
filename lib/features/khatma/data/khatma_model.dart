import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drift/drift.dart';

import '../../prayer_reminder/domain/prayer_settings.dart';
import '../domain/khatma.dart';
import '../domain/khatma_schedule.dart';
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
    super.schedule,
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
    schedule: _scheduleFromDrift(row),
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
        schedule: _scheduleFromFirestore(
          data['schedule'] as Map<String, dynamic>?,
        ),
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
    scheduleVersion: Value(schedule == null ? null : KhatmaSchedule.version),
    scheduleCity: Value(schedule?.city.cityName),
    scheduleLatitude: Value(schedule?.city.latitude),
    scheduleLongitude: Value(schedule?.city.longitude),
    scheduleTimezoneId: Value(schedule?.city.timezoneId),
    scheduleMethod: Value(schedule?.city.method.name),
    scheduleDate: Value(schedule?.anchorDate),
    firstStartUtc: Value(schedule?.firstStartUtc),
    firstEndUtc: Value(schedule?.firstEndUtc),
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
    if (schedule case final value?)
      'schedule': {
        'version': KhatmaSchedule.version,
        'city': value.city.cityName,
        'latitude': value.city.latitude,
        'longitude': value.city.longitude,
        'timezoneId': value.city.timezoneId,
        'calculationMethod': value.city.method.name,
        'anchorDate': Timestamp.fromDate(value.anchorDate),
        'firstStartUtc': Timestamp.fromDate(value.firstStartUtc),
        'firstEndUtc': Timestamp.fromDate(value.firstEndUtc),
      },
    'joinCode': joinCode,
    'pinnedNote': pinnedNote,
    'maxMembers': Khatma.maxMembers,
  };

  static KhatmaSchedule? _scheduleFromDrift(KhatmasTableData row) {
    if (row.scheduleVersion == null) return null;
    _checkScheduleVersion(row.scheduleVersion);
    return KhatmaSchedule(
      city: PrayerPlace(
        row.scheduleCity!,
        row.scheduleLatitude!,
        row.scheduleLongitude!,
        row.scheduleTimezoneId!,
        PrayerCalculationMethod.values.byName(row.scheduleMethod!),
      ),
      anchorDate: row.scheduleDate!.toUtc(),
      firstStartUtc: row.firstStartUtc!.toUtc(),
      firstEndUtc: row.firstEndUtc!.toUtc(),
    );
  }

  static KhatmaSchedule? _scheduleFromFirestore(Map<String, dynamic>? data) {
    if (data == null) return null;
    _checkScheduleVersion(data['version']);
    return KhatmaSchedule(
      city: PrayerPlace(
        data['city'] as String,
        (data['latitude'] as num).toDouble(),
        (data['longitude'] as num).toDouble(),
        data['timezoneId'] as String,
        PrayerCalculationMethod.values.byName(
          data['calculationMethod'] as String,
        ),
      ),
      anchorDate: (data['anchorDate'] as Timestamp).toDate().toUtc(),
      firstStartUtc: (data['firstStartUtc'] as Timestamp).toDate().toUtc(),
      firstEndUtc: (data['firstEndUtc'] as Timestamp).toDate().toUtc(),
    );
  }

  static void _checkScheduleVersion(Object? version) {
    if (version != KhatmaSchedule.version) {
      throw const FormatException('Unsupported Khatma schedule version');
    }
  }
}

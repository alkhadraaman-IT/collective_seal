import 'package:cloud_firestore/cloud_firestore.dart';

import '../../khatma/data/khatma_database.dart';

abstract final class HomeReadingModel {
  static String assignmentId(int cycle, int slot) => 'c${cycle}_s$slot';

  static String legacyId(int cycle, String uid) => '${cycle}_$uid';

  static HomeReading fromFirestore({
    required String khatmaId,
    required String assignmentId,
    required int cycle,
    required String? uid,
    required int slot,
    required Map<String, dynamic> data,
  }) => HomeReading(
    khatmaId: khatmaId,
    assignmentId: assignmentId,
    cycle: cycle,
    uid: uid,
    slot: slot,
    juz: data['juz'] as int,
    doneAt: (data['doneAt'] as Timestamp).toDate(),
    note: data['note'] as String?,
    substituteFor: data['substituteFor'] as String?,
    readerUid: data['readerUid'] as String?,
    pendingSync: false,
  );

  static Map<String, Object?> toFirestore(
    HomeReading reading, {
    bool volunteer = false,
  }) => {
    if (reading.assignmentId == assignmentId(reading.cycle, reading.slot)) ...{
      'cycle': reading.cycle,
      'slot': reading.slot,
      'uid': volunteer ? null : reading.uid,
      if (volunteer) 'readerUid': reading.uid,
    },
    'juz': reading.juz,
    'doneAt': Timestamp.fromDate(reading.doneAt),
    'note': reading.note ?? '',
    if (reading.substituteFor != null) 'substituteFor': reading.substituteFor,
  };
}

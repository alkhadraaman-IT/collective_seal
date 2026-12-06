import 'package:drift/drift.dart';

import '../../khatma/domain/khatma.dart';

class MemberRosterHeaders extends Table {
  TextColumn get khatmaId => text()();
  TextColumn get adminId => text()();
  TextColumn get type => textEnum<KhatmaType>()();
  DateTimeColumn get startDate => dateTime()();
  IntColumn get cyclesPassed => integer()();
  IntColumn get activeCount => integer()();
  IntColumn get waitlistCount => integer()();

  @override
  Set<Column> get primaryKey => {adminId, khatmaId};
}

class MemberRosterEntries extends Table {
  TextColumn get khatmaId => text()();
  TextColumn get adminId => text()();
  TextColumn get uid => text()();
  TextColumn get displayName => text()();
  TextColumn get role => text()();
  BoolColumn get standby => boolean()();
  IntColumn get slot => integer().nullable()();
  DateTimeColumn get joinedAt => dateTime().nullable()();
  IntColumn get completedReadings => integer()();

  @override
  Set<Column> get primaryKey => {adminId, khatmaId, uid};
}

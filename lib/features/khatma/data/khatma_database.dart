import 'package:drift/drift.dart';

import '../../../core/theme/data/theme_settings.dart';
import '../../account/data/account_local_data_source.dart';
import '../../dua/data/dua_acknowledgements.dart';
import '../../dua/domain/dua_prompt.dart';
import '../../home/data/home_readings.dart';
import '../../home/data/vacant_assignments.dart';
import '../../member_management/data/member_roster_tables.dart';
import '../../stats/data/stats_tables.dart';
import '../../wird/data/wird_journals.dart';
import '../domain/khatma.dart';

part 'khatma_database.g.dart';

class KhatmasTable extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get type => textEnum<KhatmaType>()();
  TextColumn get gender => textEnum<KhatmaGender>()();
  TextColumn get adminId => text()();
  DateTimeColumn get startDate => dateTime()();
  IntColumn get scheduleVersion => integer().nullable()();
  TextColumn get scheduleCity => text().nullable()();
  RealColumn get scheduleLatitude => real().nullable()();
  RealColumn get scheduleLongitude => real().nullable()();
  TextColumn get scheduleTimezoneId => text().nullable()();
  TextColumn get scheduleMethod => text().nullable()();
  DateTimeColumn get scheduleDate => dateTime().nullable()();
  DateTimeColumn get firstStartUtc => dateTime().nullable()();
  DateTimeColumn get firstEndUtc => dateTime().nullable()();
  TextColumn get joinCode => text()();
  TextColumn get pinnedNote => text().nullable()();
  IntColumn get maxMembers =>
      integer().customConstraint('NOT NULL CHECK (max_members = 30)')();
  TextColumn get sync => textEnum<KhatmaSync>()();
  TextColumn get syncError => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class KhatmaSlots extends Table {
  TextColumn get khatmaId => text().references(KhatmasTable, #id)();
  IntColumn get slot => integer()();
  TextColumn get uid => text()();

  @override
  Set<Column> get primaryKey => {khatmaId, slot};
}

class KhatmaMembers extends Table {
  TextColumn get khatmaId => text().references(KhatmasTable, #id)();
  TextColumn get uid => text()();
  IntColumn get slot => integer()();
  TextColumn get displayName => text()();
  TextColumn get role => text()();
  BoolColumn get standby => boolean()();

  @override
  Set<Column> get primaryKey => {khatmaId, uid};
}

class KhatmaProfiles extends Table {
  TextColumn get uid => text()();
  TextColumn get name => text()();
  TextColumn get gender => textEnum<KhatmaGender>()();

  @override
  Set<Column> get primaryKey => {uid};
}

@DriftDatabase(
  tables: [
    KhatmasTable,
    KhatmaSlots,
    KhatmaMembers,
    KhatmaProfiles,
    HomeReadings,
    VacantAssignments,
    WirdJournals,
    AccountProfiles,
    StatsAssignments,
    StatsReadings,
    StatsCoverage,
    MemberRosterHeaders,
    MemberRosterEntries,
    AppSettings,
    DuaAcknowledgements,
  ],
)
class KhatmaDatabase extends _$KhatmaDatabase {
  KhatmaDatabase(super.executor);

  @override
  int get schemaVersion => 10;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (migrator, from, to) => transaction(() async {
      if (from < 2) await migrator.createTable(homeReadings);
      if (from < 3) await migrator.createTable(wirdJournals);
      if (from < 4) await migrator.createTable(accountProfiles);
      if (from < 7) {
        // The v5 branches created different tables, and Dark Theme already
        // used v6. Drift's createTable preserves each table that already exists.
        await migrator.createTable(statsAssignments);
        await migrator.createTable(statsReadings);
        await migrator.createTable(statsCoverage);
        await migrator.createTable(memberRosterHeaders);
        await migrator.createTable(memberRosterEntries);
        await migrator.createTable(appSettings);
      }
      if (from < 8) {
        await migrator.addColumn(khatmasTable, khatmasTable.scheduleVersion);
        await migrator.addColumn(khatmasTable, khatmasTable.scheduleCity);
        await migrator.addColumn(khatmasTable, khatmasTable.scheduleLatitude);
        await migrator.addColumn(khatmasTable, khatmasTable.scheduleLongitude);
        await migrator.addColumn(khatmasTable, khatmasTable.scheduleTimezoneId);
        await migrator.addColumn(khatmasTable, khatmasTable.scheduleMethod);
        await migrator.addColumn(khatmasTable, khatmasTable.scheduleDate);
        await migrator.addColumn(khatmasTable, khatmasTable.firstStartUtc);
        await migrator.addColumn(khatmasTable, khatmasTable.firstEndUtc);
        if (from >= 2) {
          await migrator.alterTable(
            TableMigration(
              homeReadings,
              newColumns: [homeReadings.assignmentId, homeReadings.readerUid],
              columnTransformer: {
                homeReadings.assignmentId: const CustomExpression<String>(
                  "cycle || '_' || uid",
                ),
              },
            ),
          );
        }
      }
      if (from < 9) {
        if (from == 8) {
          await migrator.alterTable(
            TableMigration(homeReadings, newColumns: [homeReadings.readerUid]),
          );
        }
        await migrator.createTable(vacantAssignments);
      }
      if (from < 10) {
        if (from == 9) {
          await migrator.addColumn(homeReadings, homeReadings.readerUid);
        }
        await migrator.createTable(duaAcknowledgements);
      }
    }),
  );
}

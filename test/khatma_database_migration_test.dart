import 'dart:io';

import 'package:collective_seal/core/theme/data/drift_theme_preference.dart';
import 'package:collective_seal/core/theme/domain/theme_preference.dart';
import 'package:collective_seal/features/khatma/data/khatma_database.dart';
import 'package:dartz/dartz.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

const _statsTables = {'stats_assignments', 'stats_readings', 'stats_coverage'};
const _rosterTables = {'member_roster_headers', 'member_roster_entries'};
const _themeTables = {'app_settings'};
const _featureTables = {..._statsTables, ..._rosterTables, ..._themeTables};
const _laterSharedTables = {
  'home_readings',
  'wird_journals',
  'account_profiles',
};

void main() {
  const variants = {
    'legacy v1': (version: 1, featureTables: <String>{}),
    'Stats v5': (version: 5, featureTables: _statsTables),
    'Member Management v5': (version: 5, featureTables: _rosterTables),
    'Dark Theme v6': (
      version: 6,
      featureTables: {..._statsTables, ..._themeTables},
    ),
    'integrated v7': (version: 7, featureTables: _featureTables),
    'Maghrib schedule v8': (version: 8, featureTables: _featureTables),
    'Volunteer assignments v9': (version: 9, featureTables: _featureTables),
  };

  for (final MapEntry(key: name, value: variant) in variants.entries) {
    test('upgrades $name and preserves existing rows', () async {
      final directory = await Directory.systemTemp.createTemp('khatma_schema_');
      addTearDown(() => directory.delete(recursive: true));
      final file = File('${directory.path}/khatma.sqlite');
      final original = KhatmaDatabase(NativeDatabase(file));
      try {
        if (variant.version < 8) {
          for (final column in [
            'schedule_version',
            'schedule_city',
            'schedule_latitude',
            'schedule_longitude',
            'schedule_timezone_id',
            'schedule_method',
            'schedule_date',
            'first_start_utc',
            'first_end_utc',
          ]) {
            await original.customStatement(
              'ALTER TABLE khatmas_table DROP COLUMN $column',
            );
          }
        }
        await original.customStatement('DROP TABLE dua_acknowledgements');
        if (variant.version < 9) {
          await original.customStatement('DROP TABLE vacant_assignments');
        }
        await original.customStatement(
          "INSERT INTO khatmas_table "
          "(id, name, type, gender, admin_id, start_date, join_code, max_members, sync) "
          "VALUES ('group', 'Group', 'weekly', 'male', 'reader', 123, 'join', 30, 'pending')",
        );
        if (variant.version >= 2) {
          final hasAssignmentId = variant.version >= 8;
          await original.customStatement('DROP TABLE home_readings');
          await original.customStatement('''
            CREATE TABLE home_readings (
              khatma_id TEXT NOT NULL REFERENCES khatmas_table (id),
              ${hasAssignmentId ? 'assignment_id TEXT NOT NULL,' : ''}
              cycle INTEGER NOT NULL,
              uid TEXT ${variant.version < 9 ? 'NOT NULL' : ''},
              slot INTEGER NOT NULL,
              juz INTEGER NOT NULL,
              done_at INTEGER NOT NULL,
              note TEXT,
              substitute_for TEXT,
              pending_sync INTEGER NOT NULL,
              sync_error TEXT,
              PRIMARY KEY (khatma_id, ${hasAssignmentId ? 'assignment_id' : 'cycle, uid'})
            )
          ''');
          await original.customStatement(
            "INSERT INTO home_readings VALUES "
            "('group', ${hasAssignmentId ? "'c1_s0', " : ''}1, 'reader', 0, 1, 124, NULL, NULL, 1, NULL), "
            "('group', ${hasAssignmentId ? "'1_previous', " : ''}1, 'previous', 0, 1, 125, NULL, NULL, 0, 'rejected')",
          );
        }
        await original.customStatement(
          "INSERT INTO khatma_profiles VALUES ('reader', 'Reader', 'male')",
        );
        if (variant.featureTables.contains('stats_readings')) {
          await original.customStatement(
            "INSERT INTO stats_readings "
            "VALUES ('reader', 'group', 'reading', 1, NULL, 123)",
          );
        }
        if (variant.featureTables.contains('member_roster_entries')) {
          await original.customStatement(
            "INSERT INTO member_roster_entries "
            "VALUES ('group', 'admin', 'reader', 'Reader', 'member', 0, 1, NULL, 3)",
          );
        }
        if (variant.featureTables.contains('app_settings')) {
          await original.customStatement(
            "INSERT INTO app_settings VALUES ('theme_mode', 'dark')",
          );
        }
        // The branch variants use the same definitions for tables they share.
        final missing = _featureTables.difference(variant.featureTables);
        if (variant.version == 1) missing.addAll(_laterSharedTables);
        for (final table in missing) {
          await original.customStatement('DROP TABLE $table');
        }
        await original.customStatement(
          'PRAGMA user_version = ${variant.version}',
        );
      } finally {
        await original.close();
      }

      final upgraded = KhatmaDatabase(NativeDatabase(file));
      addTearDown(upgraded.close);
      final tables = await upgraded
          .customSelect("SELECT name FROM sqlite_master WHERE type = 'table'")
          .map((row) => row.read<String>('name'))
          .get();
      expect(
        tables,
        containsAll({
          ..._laterSharedTables,
          ..._featureTables,
          'vacant_assignments',
          'dua_acknowledgements',
        }),
      );
      final version = await upgraded
          .customSelect('PRAGMA user_version')
          .getSingle();
      expect(version.read<int>('user_version'), 10);
      final group = await upgraded.select(upgraded.khatmasTable).getSingle();
      expect(group.scheduleCity, isNull);
      expect(group.startDate.millisecondsSinceEpoch, 123000);
      final readings = await upgraded.select(upgraded.homeReadings).get();
      if (variant.version == 1) {
        expect(readings, isEmpty);
      } else {
        expect(
          readings.map((row) => row.assignmentId),
          unorderedEquals([
            variant.version >= 8 ? 'c1_s0' : '1_reader',
            '1_previous',
          ]),
        );
        expect(
          readings.singleWhere((row) => row.uid == 'reader').pendingSync,
          isTrue,
        );
        expect(
          readings.singleWhere((row) => row.uid == 'previous').syncError,
          'rejected',
        );
      }
      expect(
        (await upgraded.select(upgraded.khatmaProfiles).getSingle()).name,
        'Reader',
      );

      final reading = await upgraded
          .select(upgraded.statsReadings)
          .getSingleOrNull();
      final member = await upgraded
          .select(upgraded.memberRosterEntries)
          .getSingleOrNull();
      final setting = await upgraded
          .select(upgraded.appSettings)
          .getSingleOrNull();
      expect(
        reading?.readingId,
        variant.featureTables.contains('stats_readings') ? 'reading' : isNull,
      );
      expect(
        member?.displayName,
        variant.featureTables.contains('member_roster_entries')
            ? 'Reader'
            : isNull,
      );
      expect(
        setting?.value,
        variant.featureTables.contains('app_settings') ? 'dark' : isNull,
      );

      final theme = DriftThemePreferenceRepository(
        ThemePreferenceLocalDataSource(upgraded),
      );
      expect(
        await LoadThemePreference(theme)(),
        Right(
          variant.featureTables.contains('app_settings')
              ? ThemePreference.dark
              : ThemePreference.system,
        ),
      );
      expect(
        await SaveThemePreference(theme)(ThemePreference.light),
        const Right(unit),
      );
      expect(
        await LoadThemePreference(theme)(),
        const Right(ThemePreference.light),
      );
    });
  }
}

import 'dart:io';

import 'package:collective_seal/features/khatma/data/khatma_database.dart';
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
  };

  for (final MapEntry(key: name, value: variant) in variants.entries) {
    test('upgrades $name and preserves existing rows', () async {
      final directory = await Directory.systemTemp.createTemp('khatma_schema_');
      addTearDown(() => directory.delete(recursive: true));
      final file = File('${directory.path}/khatma.sqlite');
      final original = KhatmaDatabase(NativeDatabase(file));
      try {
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
      expect(tables, containsAll({..._laterSharedTables, ..._featureTables}));
      final version = await upgraded
          .customSelect('PRAGMA user_version')
          .getSingle();
      expect(version.read<int>('user_version'), 7);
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
    });
  }
}

import 'dart:async';
import 'dart:io';

import 'package:collective_seal/core/errors/failure.dart';
import 'package:collective_seal/core/theme/data/drift_theme_preference.dart';
import 'package:collective_seal/core/theme/domain/theme_preference.dart';
import 'package:collective_seal/core/theme/presentation/theme_mode_notifier.dart';
import 'package:collective_seal/features/khatma/data/khatma_database.dart';
import 'package:collective_seal/features/khatma/domain/khatma.dart';
import 'package:dartz/dartz.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _PendingRepository implements ThemePreferenceRepository {
  final writes = <ThemePreference>[];
  final result = Completer<Either<Failure, Unit>>();

  @override
  Future<Either<Failure, ThemePreference>> load() async =>
      const Right(ThemePreference.dark);

  @override
  Future<Either<Failure, Unit>> save(ThemePreference preference) {
    writes.add(preference);
    return result.future;
  }
}

void main() {
  test(
    'Drift persists each choice and defaults missing or unknown values',
    () async {
      final directory = await Directory.systemTemp.createTemp('theme_test_');
      addTearDown(() => directory.delete(recursive: true));
      final file = File('${directory.path}/settings.sqlite');
      var db = KhatmaDatabase(NativeDatabase(file));
      addTearDown(() => db.close());

      ThemePreferenceRepository repository() =>
          DriftThemePreferenceRepository(ThemePreferenceLocalDataSource(db));

      expect(
        await LoadThemePreference(repository())(),
        const Right(ThemePreference.system),
      );
      for (final preference in ThemePreference.values) {
        expect(
          await SaveThemePreference(repository())(preference),
          const Right(unit),
        );
        await db.close();
        db = KhatmaDatabase(NativeDatabase(file));
        expect(await LoadThemePreference(repository())(), Right(preference));
      }
      await ThemePreferenceLocalDataSource(db).write('unknown');
      expect(
        await LoadThemePreference(repository())(),
        const Right(ThemePreference.system),
      );
    },
  );

  test('upgrading a version 5 database keeps existing records', () async {
    final directory = await Directory.systemTemp.createTemp('theme_migration_');
    addTearDown(() => directory.delete(recursive: true));
    final file = File('${directory.path}/upgrade.sqlite');
    final original = KhatmaDatabase(NativeDatabase(file));
    try {
      await original
          .into(original.khatmaProfiles)
          .insert(
            KhatmaProfilesCompanion.insert(
              uid: 'existing',
              name: 'أحمد',
              gender: KhatmaGender.male,
            ),
          );
      await original.customStatement('DROP TABLE app_settings');
      await original.customStatement('PRAGMA user_version = 5');
    } finally {
      await original.close();
    }

    final upgraded = KhatmaDatabase(NativeDatabase(file));
    addTearDown(upgraded.close);
    expect(
      (await upgraded.select(upgraded.khatmaProfiles).getSingle()).name,
      'أحمد',
    );
    final repository = DriftThemePreferenceRepository(
      ThemePreferenceLocalDataSource(upgraded),
    );
    expect(
      await LoadThemePreference(repository)(),
      const Right(ThemePreference.system),
    );
    expect(
      await SaveThemePreference(repository)(ThemePreference.dark),
      const Right(unit),
    );
  });

  test('notifier applies the mode immediately and persists it once', () async {
    final repository = _PendingRepository();
    final container = ProviderContainer.test(
      overrides: [
        initialThemePreferenceProvider.overrideWithValue(ThemePreference.dark),
        saveThemePreferenceProvider.overrideWithValue(
          SaveThemePreference(repository),
        ),
      ],
    );
    final notifier = container.read(appThemeModeProvider.notifier);
    expect(container.read(appThemeModeProvider), (
      mode: ThemeMode.dark,
      saving: false,
    ));

    await notifier.selectMode(ThemeMode.dark);
    final save = notifier.selectMode(ThemeMode.light);
    expect(container.read(appThemeModeProvider), (
      mode: ThemeMode.light,
      saving: true,
    ));
    await notifier.selectMode(ThemeMode.system);
    expect(repository.writes, [ThemePreference.light]);

    repository.result.complete(const Right(unit));
    await save;
    expect(container.read(appThemeModeProvider), (
      mode: ThemeMode.light,
      saving: false,
    ));
  });

  test('notifier keeps the last saved mode on storage failure', () async {
    final repository = _PendingRepository();
    final container = ProviderContainer.test(
      overrides: [
        saveThemePreferenceProvider.overrideWithValue(
          SaveThemePreference(repository),
        ),
      ],
    );
    final save = container
        .read(appThemeModeProvider.notifier)
        .selectMode(ThemeMode.dark);
    final failed = expectLater(save, throwsA(isA<Failure>()));
    repository.result.complete(const Left(Failure('تعذّر الحفظ.')));
    await failed;
    expect(container.read(appThemeModeProvider), (
      mode: ThemeMode.system,
      saving: false,
    ));
  });
}

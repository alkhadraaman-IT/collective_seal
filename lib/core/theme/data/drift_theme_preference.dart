import 'package:dartz/dartz.dart';

import '../../../features/khatma/data/khatma_database.dart';
import '../../errors/failure.dart';
import '../domain/theme_preference.dart';

class ThemePreferenceLocalDataSource {
  const ThemePreferenceLocalDataSource(this._database);

  static const _key = 'theme_mode';
  final KhatmaDatabase _database;

  Future<String?> read() async {
    final query = _database.select(_database.appSettings)
      ..where((row) => row.key.equals(_key));
    return (await query.getSingleOrNull())?.value;
  }

  Future<void> write(String value) => _database
      .into(_database.appSettings)
      .insertOnConflictUpdate(
        AppSettingsCompanion.insert(key: _key, value: value),
      );
}

class DriftThemePreferenceRepository implements ThemePreferenceRepository {
  const DriftThemePreferenceRepository(this._local);

  final ThemePreferenceLocalDataSource _local;

  @override
  Future<Either<Failure, ThemePreference>> load() async {
    try {
      final value = await _local.read();
      return Right(switch (value) {
        'light' => ThemePreference.light,
        'dark' => ThemePreference.dark,
        _ => ThemePreference.system,
      });
    } on Exception {
      return const Left(Failure('تعذّر تحميل إعداد المظهر.'));
    }
  }

  @override
  Future<Either<Failure, Unit>> save(ThemePreference preference) async {
    try {
      await _local.write(preference.name);
      return const Right(unit);
    } on Exception {
      return const Left(Failure('تعذّر حفظ إعداد المظهر. حاول مرة أخرى.'));
    }
  }
}

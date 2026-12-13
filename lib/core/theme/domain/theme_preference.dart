import 'package:dartz/dartz.dart';

import '../../errors/failure.dart';
import '../../utils/app_logger.dart';

enum ThemePreference { light, dark, system }

abstract interface class ThemePreferenceRepository {
  Future<Either<Failure, ThemePreference>> load();
  Future<Either<Failure, Unit>> save(ThemePreference preference);
}

class LoadThemePreference {
  const LoadThemePreference(this._repository);

  final ThemePreferenceRepository _repository;

  Future<Either<Failure, ThemePreference>> call() {
    AppLogger.log('LoadThemePreference: started');
    return _repository.load();
  }
}

class SaveThemePreference {
  const SaveThemePreference(this._repository);

  final ThemePreferenceRepository _repository;

  Future<Either<Failure, Unit>> call(ThemePreference preference) {
    AppLogger.log('SaveThemePreference: started');
    return _repository.save(preference);
  }
}

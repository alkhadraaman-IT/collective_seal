import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get_it/get_it.dart';

import '../../features/stats/data/stats_history_cache.dart';
import '../../features/stats/data/stats_local_data_source.dart';
import '../../features/stats/data/stats_remote_data_source.dart';
import '../../features/stats/data/stats_repository_impl.dart';
import '../../features/stats/data/stats_timezone.dart';
import '../../features/stats/domain/stats_use_cases.dart';
import '../auth/session_coordinator.dart';

void configureStatsDependencies(GetIt services) {
  services.registerLazySingleton(() => StatsLocalDataSource(services()));
  services.registerLazySingleton(() => StatsHistoryCache(services()));
  if (Firebase.apps.isNotEmpty) {
    services.registerLazySingleton<StatsRemoteDataSource>(
      () => FirestoreStatsDataSource(
        FirebaseFirestore.instance,
        FirebaseAuth.instance,
      ),
    );
  }
  services.registerLazySingleton<StatsRepository>(
    () => StatsRepositoryImpl(
      services(),
      services(),
      services.isRegistered<StatsRemoteDataSource>() ? services() : null,
      statsDeviceTimezone,
      sessions: services<SessionCoordinator>(),
    ),
  );
  services.registerLazySingleton(() => WatchStatsUseCase(services()));
}

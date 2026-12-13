import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get_it/get_it.dart';

import '../../features/account/data/account_local_data_source.dart';
import '../../features/account/data/account_remote_data_source.dart';
import '../../features/account/data/account_repository_impl.dart';
import '../../features/account/domain/account_use_cases.dart';
import '../../features/home/data/firestore_home_data_source.dart';
import '../../features/home/data/home_local_data_source.dart';
import '../../features/home/data/home_remote_data_source.dart';
import '../../features/home/data/home_repository_impl.dart';
import '../../features/home/domain/home_use_cases.dart';
import '../../features/khatma/data/khatma_database.dart';
import '../../features/khatma/data/khatma_local_data_source.dart';
import '../../features/khatma/data/khatma_remote_data_source.dart';
import '../../features/khatma/data/khatma_repository_impl.dart';
import '../../features/khatma/domain/khatma_repository.dart';
import '../../features/khatma/domain/khatma_use_cases.dart';
import '../../features/wird/data/drift_wird_repository.dart';
import '../../features/wird/data/firestore_help_requests.dart';
import '../../features/wird/data/help_requests_repository.dart';
import '../../features/wird/domain/help_requests.dart';
import '../../features/wird/domain/wird_use_cases.dart';
import '../auth/session_coordinator.dart';
import '../auth/sign_in_for_khatma.dart';
import '../notifications/push_notifications.dart';
import '../theme/data/drift_theme_preference.dart';
import '../theme/domain/theme_preference.dart';
import '../utils/app_logger.dart';
import 'member_management_dependencies.dart';
import 'prayer_dependencies.dart';
import 'stats_dependencies.dart';

final services = GetIt.instance;

Future<void> configureDependencies() async {
  configurePrayerDependencies(services);
  await _initializeFirebase();
  final auth = Firebase.apps.isEmpty ? null : FirebaseAuth.instance;
  final sessions = SessionCoordinator(
    () => auth?.currentUser?.uid,
    auth?.authStateChanges().map((user) => user?.uid) ?? const Stream.empty(),
  );
  services.registerSingleton(sessions, dispose: (value) => value.close());
  final push = auth != null && PushNotifications.supported
      ? PushNotifications(
          FirebaseMessaging.instance,
          FirebaseFirestore.instance,
          sessions,
        )
      : null;
  if (push != null) {
    services.registerSingleton(push, dispose: (value) => value.dispose());
  }
  services.registerLazySingleton(
    () => KhatmaDatabase(
      driftDatabase(
        name: 'collective_seal',
        web: DriftWebOptions(
          sqlite3Wasm: Uri.parse('sqlite3.wasm'),
          driftWorker: Uri.parse('drift_worker.dart.js'),
        ),
      ),
    ),
    dispose: (db) => db.close(),
  );
  services.registerLazySingleton(
    () => ThemePreferenceLocalDataSource(services()),
  );
  services.registerLazySingleton<ThemePreferenceRepository>(
    () => DriftThemePreferenceRepository(services()),
  );
  services.registerLazySingleton(() => LoadThemePreference(services()));
  services.registerLazySingleton(() => SaveThemePreference(services()));
  services.registerLazySingleton(() => KhatmaLocalDataSource(services()));
  if (Firebase.apps.isNotEmpty) {
    services.registerLazySingleton(
      () => SignInForKhatma(FirebaseAuth.instance, sessions),
    );
    services.registerLazySingleton<KhatmaRemoteDataSource>(
      () => FirestoreKhatmaDataSource(
        FirebaseFirestore.instance,
        FirebaseAuth.instance,
      ),
    );
  }
  configureMemberManagementDependencies(services);
  final repository = KhatmaRepositoryImpl(
    services(),
    services.isRegistered<KhatmaRemoteDataSource>()
        ? services<KhatmaRemoteDataSource>()
        : null,
    sessions,
  );
  services.registerSingleton<KhatmaRepository>(
    repository,
    dispose: (_) => repository.close(),
  );
  services.registerLazySingleton(() => CreateKhatmaUseCase(services()));
  services.registerLazySingleton(() => WatchKhatmaUseCase(services()));
  services.registerLazySingleton(() => HomeLocalDataSource(services()));
  if (services.isRegistered<KhatmaRemoteDataSource>()) {
    services.registerLazySingleton<HomeRemoteDataSource>(
      () => FirestoreHomeDataSource(
        FirebaseFirestore.instance,
        services(),
        sessions,
      ),
    );
  }
  services.registerLazySingleton<HomeRepositoryImpl>(
    () => HomeRepositoryImpl(
      services(),
      services.isRegistered<HomeRemoteDataSource>()
          ? services<HomeRemoteDataSource>()
          : null,
      sessions,
      flushHelp: services<FirestoreDriftHelpRequestsRepository>().flush,
    ),
  );
  services.registerLazySingleton<HomeRepository>(
    () => services<HomeRepositoryImpl>(),
  );
  services.registerLazySingleton(() => WatchHomeUseCase(services()));
  services.registerLazySingleton(() => ClaimVacancyUseCase(services()));
  services.registerLazySingleton(() => MarkReadingUseCase(services()));
  services.registerLazySingleton<WirdRepository>(
    () => DriftWirdRepository(
      services(),
      () => auth?.currentUser?.uid,
      sessions: sessions,
    ),
  );
  services.registerLazySingleton(() => WatchWirdJournalUseCase(services()));
  services.registerLazySingleton(() => SaveWirdNoteUseCase(services()));
  services.registerLazySingleton(
    () => FirestoreDriftHelpRequestsRepository(
      services(),
      services(),
      sessions,
      auth == null
          ? null
          : FirestoreHelpRequests(FirebaseFirestore.instance, sessions),
    ),
  );
  services.registerLazySingleton(
    () => WirdHelpUseCases(services<FirestoreDriftHelpRequestsRepository>()),
  );
  services.registerLazySingleton(() => AccountLocalDataSource(services()));
  if (Firebase.apps.isNotEmpty) {
    services.registerLazySingleton<AccountRemoteDataSource>(
      () => FirebaseAccountDataSource(
        FirebaseAuth.instance,
        FirebaseFirestore.instance,
        unregisterPush: push?.unregister,
      ),
    );
  }
  final account = AccountRepositoryImpl(
    services(),
    services.isRegistered<AccountRemoteDataSource>() ? services() : null,
    (session) async {
      await Future.wait([
        repository.syncPending(session),
        services<HomeRepositoryImpl>().syncPending(session),
      ]);
    },
    sessions,
  );
  await account.recoverPendingSignOut();
  services.registerSingleton<AccountRepository>(account);
  repository.start();
  services.registerLazySingleton(() => WatchAccountUseCase(services()));
  services.registerLazySingleton(() => SignOutAccountUseCase(services()));
  services.registerLazySingleton(() => RetryAccountSyncUseCase(services()));
  configureStatsDependencies(services);
}

Future<void> _initializeFirebase() async {
  const apiKey = String.fromEnvironment('FIREBASE_API_KEY');
  const appId = String.fromEnvironment('FIREBASE_APP_ID');
  const senderId = String.fromEnvironment('FIREBASE_MESSAGING_SENDER_ID');
  const projectId = String.fromEnvironment('FIREBASE_PROJECT_ID');
  try {
    await Firebase.initializeApp(
      options:
          apiKey.isEmpty ||
              appId.isEmpty ||
              senderId.isEmpty ||
              projectId.isEmpty
          ? null
          : const FirebaseOptions(
              apiKey: apiKey,
              appId: appId,
              messagingSenderId: senderId,
              projectId: projectId,
              authDomain: bool.hasEnvironment('FIREBASE_AUTH_DOMAIN')
                  ? String.fromEnvironment('FIREBASE_AUTH_DOMAIN')
                  : null,
            ),
    );
  } on Exception {
    AppLogger.log('configureDependencies: Firebase configuration unavailable');
  }
}

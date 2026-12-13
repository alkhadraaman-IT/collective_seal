import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get_it/get_it.dart';

import '../../features/khatma/data/khatma_remote_data_source.dart';
import '../../features/member_management/data/member_roster_local_data_source.dart';
import '../../features/member_management/data/member_roster_remote_data_source.dart';
import '../../features/member_management/data/member_roster_repository_impl.dart';
import '../../features/member_management/domain/member_roster_use_cases.dart';
import '../auth/session_coordinator.dart';

void configureMemberManagementDependencies(GetIt services) {
  services.registerLazySingleton(() => MemberRosterLocalDataSource(services()));
  if (services.isRegistered<KhatmaRemoteDataSource>()) {
    services.registerLazySingleton<MemberRosterRemoteDataSource>(
      () => FirestoreMemberRosterDataSource(
        FirebaseFirestore.instance,
        services(),
      ),
    );
  }
  services.registerLazySingleton<MemberRosterRepository>(
    () => MemberRosterRepositoryImpl(
      services(),
      services.isRegistered<MemberRosterRemoteDataSource>() ? services() : null,
      sessions: services<SessionCoordinator>(),
    ),
  );
  services.registerLazySingleton(() => WatchRosterSessionUseCase(services()));
  services.registerLazySingleton(() => WatchMemberRosterUseCase(services()));
  services.registerLazySingleton(() => RefreshMemberRosterUseCase(services()));
}

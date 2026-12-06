// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member_roster_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(watchRosterSessionUseCase)
final watchRosterSessionUseCaseProvider = WatchRosterSessionUseCaseProvider._();

final class WatchRosterSessionUseCaseProvider
    extends
        $FunctionalProvider<
          WatchRosterSessionUseCase,
          WatchRosterSessionUseCase,
          WatchRosterSessionUseCase
        >
    with $Provider<WatchRosterSessionUseCase> {
  WatchRosterSessionUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'watchRosterSessionUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$watchRosterSessionUseCaseHash();

  @$internal
  @override
  $ProviderElement<WatchRosterSessionUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  WatchRosterSessionUseCase create(Ref ref) {
    return watchRosterSessionUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WatchRosterSessionUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WatchRosterSessionUseCase>(value),
    );
  }
}

String _$watchRosterSessionUseCaseHash() =>
    r'53bc62e330d49392d8419a9bfb9bd7f9bf080951';

@ProviderFor(watchMemberRosterUseCase)
final watchMemberRosterUseCaseProvider = WatchMemberRosterUseCaseProvider._();

final class WatchMemberRosterUseCaseProvider
    extends
        $FunctionalProvider<
          WatchMemberRosterUseCase,
          WatchMemberRosterUseCase,
          WatchMemberRosterUseCase
        >
    with $Provider<WatchMemberRosterUseCase> {
  WatchMemberRosterUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'watchMemberRosterUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$watchMemberRosterUseCaseHash();

  @$internal
  @override
  $ProviderElement<WatchMemberRosterUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  WatchMemberRosterUseCase create(Ref ref) {
    return watchMemberRosterUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WatchMemberRosterUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WatchMemberRosterUseCase>(value),
    );
  }
}

String _$watchMemberRosterUseCaseHash() =>
    r'4f32281e5e9ae874e8bc95b28ccb25fab8c69c34';

@ProviderFor(refreshMemberRosterUseCase)
final refreshMemberRosterUseCaseProvider =
    RefreshMemberRosterUseCaseProvider._();

final class RefreshMemberRosterUseCaseProvider
    extends
        $FunctionalProvider<
          RefreshMemberRosterUseCase,
          RefreshMemberRosterUseCase,
          RefreshMemberRosterUseCase
        >
    with $Provider<RefreshMemberRosterUseCase> {
  RefreshMemberRosterUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'refreshMemberRosterUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$refreshMemberRosterUseCaseHash();

  @$internal
  @override
  $ProviderElement<RefreshMemberRosterUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  RefreshMemberRosterUseCase create(Ref ref) {
    return refreshMemberRosterUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RefreshMemberRosterUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RefreshMemberRosterUseCase>(value),
    );
  }
}

String _$refreshMemberRosterUseCaseHash() =>
    r'a496ae302d6a119ff7cf2e50ce76dde4253c8d73';

@ProviderFor(rosterSession)
final rosterSessionProvider = RosterSessionProvider._();

final class RosterSessionProvider
    extends $FunctionalProvider<AsyncValue<String?>, String?, Stream<String?>>
    with $FutureModifier<String?>, $StreamProvider<String?> {
  RosterSessionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'rosterSessionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$rosterSessionHash();

  @$internal
  @override
  $StreamProviderElement<String?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<String?> create(Ref ref) {
    return rosterSession(ref);
  }
}

String _$rosterSessionHash() => r'5fad2a79586b9e0452ca388fdbce2bce4c873bb9';

@ProviderFor(MemberSearch)
final memberSearchProvider = MemberSearchFamily._();

final class MemberSearchProvider
    extends $NotifierProvider<MemberSearch, String> {
  MemberSearchProvider._({
    required MemberSearchFamily super.from,
    required RosterKey super.argument,
  }) : super(
         retry: null,
         name: r'memberSearchProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$memberSearchHash();

  @override
  String toString() {
    return r'memberSearchProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  MemberSearch create() => MemberSearch();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is MemberSearchProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$memberSearchHash() => r'715537335f7f7162c9bc4e71057eaf10626cb530';

final class MemberSearchFamily extends $Family
    with $ClassFamilyOverride<MemberSearch, String, String, String, RosterKey> {
  MemberSearchFamily._()
    : super(
        retry: null,
        name: r'memberSearchProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  MemberSearchProvider call(RosterKey key) =>
      MemberSearchProvider._(argument: key, from: this);

  @override
  String toString() => r'memberSearchProvider';
}

abstract class _$MemberSearch extends $Notifier<String> {
  late final _$args = ref.$arg as RosterKey;
  RosterKey get key => _$args;

  String build(RosterKey key);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(MemberRoster)
final memberRosterProvider = MemberRosterFamily._();

final class MemberRosterProvider
    extends $StreamNotifierProvider<MemberRoster, MemberRosterSnapshot?> {
  MemberRosterProvider._({
    required MemberRosterFamily super.from,
    required RosterKey super.argument,
  }) : super(
         retry: null,
         name: r'memberRosterProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$memberRosterHash();

  @override
  String toString() {
    return r'memberRosterProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  MemberRoster create() => MemberRoster();

  @override
  bool operator ==(Object other) {
    return other is MemberRosterProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$memberRosterHash() => r'bcac8423023c20a9eef3dd5e9b4675ee8ea8f2ea';

final class MemberRosterFamily extends $Family
    with
        $ClassFamilyOverride<
          MemberRoster,
          AsyncValue<MemberRosterSnapshot?>,
          MemberRosterSnapshot?,
          Stream<MemberRosterSnapshot?>,
          RosterKey
        > {
  MemberRosterFamily._()
    : super(
        retry: null,
        name: r'memberRosterProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  MemberRosterProvider call(RosterKey key) =>
      MemberRosterProvider._(argument: key, from: this);

  @override
  String toString() => r'memberRosterProvider';
}

abstract class _$MemberRoster extends $StreamNotifier<MemberRosterSnapshot?> {
  late final _$args = ref.$arg as RosterKey;
  RosterKey get key => _$args;

  Stream<MemberRosterSnapshot?> build(RosterKey key);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<MemberRosterSnapshot?>, MemberRosterSnapshot?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<MemberRosterSnapshot?>,
                MemberRosterSnapshot?
              >,
              AsyncValue<MemberRosterSnapshot?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(rosterConnection)
final rosterConnectionProvider = RosterConnectionFamily._();

final class RosterConnectionProvider
    extends
        $FunctionalProvider<
          AsyncValue<RosterConnection>,
          RosterConnection,
          FutureOr<RosterConnection>
        >
    with $FutureModifier<RosterConnection>, $FutureProvider<RosterConnection> {
  RosterConnectionProvider._({
    required RosterConnectionFamily super.from,
    required RosterKey super.argument,
  }) : super(
         retry: noRosterRetry,
         name: r'rosterConnectionProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$rosterConnectionHash();

  @override
  String toString() {
    return r'rosterConnectionProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<RosterConnection> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<RosterConnection> create(Ref ref) {
    final argument = this.argument as RosterKey;
    return rosterConnection(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is RosterConnectionProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$rosterConnectionHash() => r'5ec6f0d93b87a9d6678137ba03171c1b8b558b49';

final class RosterConnectionFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<RosterConnection>, RosterKey> {
  RosterConnectionFamily._()
    : super(
        retry: noRosterRetry,
        name: r'rosterConnectionProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  RosterConnectionProvider call(RosterKey key) =>
      RosterConnectionProvider._(argument: key, from: this);

  @override
  String toString() => r'rosterConnectionProvider';
}

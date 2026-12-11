// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wird_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Wird)
final wirdProvider = WirdFamily._();

final class WirdProvider extends $StreamNotifierProvider<Wird, WirdJournal> {
  WirdProvider._({
    required WirdFamily super.from,
    required WirdKey super.argument,
  }) : super(
         retry: null,
         name: r'wirdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$wirdHash();

  @override
  String toString() {
    return r'wirdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  Wird create() => Wird();

  @override
  bool operator ==(Object other) {
    return other is WirdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$wirdHash() => r'a87e1f47ce0c475250e479572fa774c50cc12b2f';

final class WirdFamily extends $Family
    with
        $ClassFamilyOverride<
          Wird,
          AsyncValue<WirdJournal>,
          WirdJournal,
          Stream<WirdJournal>,
          WirdKey
        > {
  WirdFamily._()
    : super(
        retry: null,
        name: r'wirdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  WirdProvider call(WirdKey key) => WirdProvider._(argument: key, from: this);

  @override
  String toString() => r'wirdProvider';
}

abstract class _$Wird extends $StreamNotifier<WirdJournal> {
  late final _$args = ref.$arg as WirdKey;
  WirdKey get key => _$args;

  Stream<WirdJournal> build(WirdKey key);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<WirdJournal>, WirdJournal>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<WirdJournal>, WirdJournal>,
              AsyncValue<WirdJournal>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

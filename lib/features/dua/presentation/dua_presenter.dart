import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/injection_container.dart';
import '../../../core/utils/app_logger.dart';
import '../../home/presentation/home_notifier.dart';
import '../data/dua_acknowledgements.dart';
import 'dua_dialog.dart';

final duaAcknowledgementStoreProvider = Provider<DuaAcknowledgementStore>(
  (_) => DuaAcknowledgementStore(services()),
);

class DuaPresenter extends ConsumerStatefulWidget {
  const DuaPresenter({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<DuaPresenter> createState() => _DuaPresenterState();
}

class _DuaPresenterState extends ConsumerState<DuaPresenter> {
  bool _presenting = false;

  @override
  void initState() {
    super.initState();
    ref.listenManual(homeProvider, (_, next) {
      if (next.asData?.value.khatmas.any(
            (card) => card.duaTriggers.isNotEmpty,
          ) !=
          true) {
        return;
      }
      WidgetsBinding.instance.addPostFrameCallback((_) => _present());
      WidgetsBinding.instance.ensureVisualUpdate();
    }, fireImmediately: true);
  }

  Future<void> _present() async {
    if (!mounted || _presenting) return;
    _presenting = true;
    try {
      while (mounted) {
        final home = ref.read(homeProvider).asData?.value;
        if (home == null) return;
        var refresh = false;
        for (final card in home.khatmas) {
          if (card.duaTriggers.isEmpty) continue;
          final store = ref.read(duaAcknowledgementStoreProvider);
          final key = (
            uid: card.memberUid,
            khatmaId: card.khatma.id,
            cycle: card.cycle.number,
          );
          final acknowledged = await store.acknowledged(key);
          if (!mounted) return;
          if (!identical(home, ref.read(homeProvider).asData?.value)) {
            refresh = true;
            break;
          }
          final triggers = card.duaTriggers.difference(acknowledged);
          if (triggers.isEmpty) continue;
          final closed = await showDialog<bool>(
            context: context,
            barrierDismissible: false,
            builder: (_) => DuaDialog(
              triggers: triggers,
              onClose: () => store.acknowledge((key: key, triggers: triggers)),
            ),
          );
          if (closed != true) return;
          refresh = true;
          break;
        }
        if (!refresh) return;
      }
    } on Exception {
      AppLogger.log('Dua: could not load reading acknowledgements');
    } finally {
      _presenting = false;
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

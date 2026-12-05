import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'prayer_providers.dart';

class PrayerReminderLifecycle extends ConsumerStatefulWidget {
  const PrayerReminderLifecycle({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<PrayerReminderLifecycle> createState() =>
      _PrayerReminderLifecycleState();
}

class _PrayerReminderLifecycleState
    extends ConsumerState<PrayerReminderLifecycle> {
  late final AppLifecycleListener _listener;

  @override
  void initState() {
    super.initState();
    _listener = AppLifecycleListener(onResume: _refresh);
    WidgetsBinding.instance.addPostFrameCallback((_) => _refresh());
  }

  void _refresh() {
    if (mounted) unawaited(ref.read(prayerActionsProvider.notifier).refresh());
  }

  @override
  void dispose() {
    _listener.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/errors/failure.dart';
import '../../home/presentation/widgets/home_navigation.dart';
import '../domain/stats_state.dart';
import 'stats_cards.dart';
import 'stats_chart.dart';
import 'stats_commitment.dart';
import 'stats_medals.dart';
import 'stats_notifier.dart';
import 'stats_visuals.dart';

class StatsPage extends ConsumerWidget {
  const StatsPage({super.key, required this.onOpen});

  final ValueChanged<HomeDestination> onOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(statsProvider);
    void retry() => ref.invalidate(statsProvider);

    return Scaffold(
      drawer: Drawer(
        child: SafeArea(
          child: ListView(
            children: [
              for (final item in const [
                HomeDestination.home,
                HomeDestination.prayer,
                HomeDestination.account,
              ])
                ListTile(
                  title: Text(item.label),
                  onTap: () {
                    Navigator.pop(context);
                    onOpen(item);
                  },
                ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: HomeBottomBar(
        selected: HomeDestination.stats,
        onOpen: onOpen,
        iconFor: (item) => StatsIcon(switch (item) {
          HomeDestination.stats => 'selected_stats',
          _ => item.icon,
        }),
      ),
      body: Column(
        children: [
          HomeHeader(
            title: 'إحصاءاتي',
            menuIcon: const StatsIcon('menu'),
            notificationIcon: const StatsIcon('bell'),
            onOpen: onOpen,
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.all(16.r),
              children: [
                stats.when(
                  loading: () => const StatsSkeleton(),
                  error: (error, _) => StatsNotice(
                    error is Failure ? error.message : 'تعذّر تحميل الإحصاءات.',
                    retry: retry,
                  ),
                  data: (data) => _StatsContent(data, retry),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatsContent extends StatelessWidget {
  const _StatsContent(this.data, this.retry);
  final StatsState data;
  final VoidCallback retry;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: 16.r,
    children: [
      if (!data.signedIn)
        const StatsNotice('سجّل الدخول للاطلاع على إحصاءاتك.')
      else ...[
        if (data.offline)
          StatsNotice(
            'أنت غير متصل. تُعرض الإحصاءات المحفوظة على جهازك.',
            retry: retry,
          ),
        if (data.refreshError case final error?)
          StatsNotice(error, retry: retry),
        if (!data.completeHistory)
          const StatsNotice('سجل الإحصاءات غير مكتمل حاليًا.'),
        if (data.isEmpty)
          StatsNotice(
            data.completeHistory
                ? 'ستظهر إحصاءاتك هنا بعد تسجيل القراءة.'
                : 'لا يتوفر سجل قراءة على هذا الجهاز بعد.',
          )
        else ...[
          StatsSummary(data),
          StatsCommitment(data),
          StatsChart(data.months),
          StatsMedals(data),
        ],
      ],
    ],
  );
}

class StatsNotice extends StatelessWidget {
  const StatsNotice(this.message, {super.key, this.retry});
  final String message;
  final VoidCallback? retry;

  @override
  Widget build(BuildContext context) => StatsPanel(
    child: Column(
      spacing: 4.r,
      children: [
        Text(message, textAlign: TextAlign.center),
        if (retry != null)
          TextButton(onPressed: retry, child: const Text('إعادة المحاولة')),
      ],
    ),
  );
}

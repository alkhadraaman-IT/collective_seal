import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_colors.dart';
import '../../home/presentation/widgets/home_ui.dart';
import '../domain/help_requests.dart';
import 'wird_visuals.dart';

class WirdHelpFeed extends StatelessWidget {
  const WirdHelpFeed({
    super.key,
    required this.entries,
    required this.onClaim,
    required this.onFulfill,
  });

  final List<HelpFeedEntry> entries;
  final ValueChanged<HelpRequest>? onClaim;
  final ValueChanged<HelpRequest>? onFulfill;

  @override
  Widget build(BuildContext context) {
    final open = entries.where(
      (entry) => entry.request.status == HelpStatus.open,
    );
    final claimed = entries.where(
      (entry) => entry.request.status == HelpStatus.claimed,
    );
    return WirdPanel(
      padding: 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8.h,
        children: [
          Text(
            'طلبات المساعدة المفتوحة',
            style: homeText(15, 20, context.colors.ink, strong: true),
          ),
          if (open.isEmpty) const Text('لا توجد طلبات مساعدة مفتوحة.'),
          for (final entry in open)
            _HelpRow(entry: entry, label: 'أنا سأقرأها عنك', onAction: onClaim),
          if (claimed.isNotEmpty)
            Text(
              'طلبات المساعدة التي تولّيتها',
              style: homeText(15, 20, context.colors.ink, strong: true),
            ),
          for (final entry in claimed)
            _HelpRow(
              entry: entry,
              label: 'تمت القراءة بالنيابة',
              onAction: onFulfill,
            ),
        ],
      ),
    );
  }
}

class _HelpRow extends StatelessWidget {
  const _HelpRow({required this.entry, required this.label, this.onAction});

  final HelpFeedEntry entry;
  final String label;
  final ValueChanged<HelpRequest>? onAction;

  @override
  Widget build(BuildContext context) {
    final action = onAction;
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('الجزء ${homeNumber(entry.request.juz)}'),
              Text(entry.requesterName),
            ],
          ),
        ),
        Flexible(
          child: TextButton(
            onPressed: action == null ? null : () => action(entry.request),
            child: Text(label),
          ),
        ),
      ],
    );
  }
}

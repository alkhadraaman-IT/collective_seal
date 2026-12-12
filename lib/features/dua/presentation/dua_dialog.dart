import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../domain/dua_prompt.dart';

class DuaDialog extends StatefulWidget {
  const DuaDialog({super.key, required this.triggers, required this.onClose});

  final Set<DuaTrigger> triggers;
  final Future<void> Function() onClose;

  @override
  State<DuaDialog> createState() => _DuaDialogState();
}

class _DuaDialogState extends State<DuaDialog> {
  bool _saving = false;
  bool _saveFailed = false;

  Future<void> _close() async {
    if (_saving) return;
    setState(() {
      _saving = true;
      _saveFailed = false;
    });
    try {
      await widget.onClose();
      if (mounted) Navigator.of(context).pop(true);
    } on Exception {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _saveFailed = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.colors;
    final subtitle = switch (widget.triggers.length) {
      2 => 'تمّت قراءة الجزء الثلاثين واكتملت ختمة المجموعة',
      _ when widget.triggers.contains(DuaTrigger.group) =>
        'اكتملت ختمة المجموعة',
      _ => 'تمّت قراءة الجزء الثلاثين',
    };
    return Directionality(
      textDirection: TextDirection.rtl,
      child: PopScope<bool>(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _close();
        },
        child: AlertDialog(
          scrollable: true,
          constraints: const BoxConstraints(maxWidth: 480),
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 24,
          ),
          backgroundColor: colors.surface,
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
            side: BorderSide(color: colors.gold.withValues(alpha: .6)),
          ),
          title: Column(
            spacing: 10,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  color: colors.homeGoldTint,
                  shape: BoxShape.circle,
                  border: Border.all(color: colors.gold.withValues(alpha: .5)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Icon(
                    Icons.auto_stories_outlined,
                    color: colors.primary,
                  ),
                ),
              ),
              Text(
                'دعاء ختم القرآن',
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.muted,
                ),
              ),
            ],
          ),
          content: Column(
            spacing: 16,
            children: [
              Divider(color: colors.gold.withValues(alpha: .55), height: 1),
              SelectableText(
                _dua,
                textAlign: TextAlign.start,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: colors.ink,
                  fontSize: 17,
                  height: 2,
                ),
              ),
              if (_saveFailed)
                Text(
                  'تعذّر حفظ الإقرار. حاول مجددًا.',
                  style: TextStyle(color: theme.colorScheme.error),
                ),
            ],
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: [
            FilledButton(
              onPressed: _saving ? null : _close,
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 12,
                ),
              ),
              child: Text(_saving ? 'جارٍ الحفظ…' : 'إغلاق'),
            ),
          ],
        ),
      ),
    );
  }
}

const _dua = '''
اللهم ارحمني بالقرآن، واجعله لي إمامًا ونورًا وهدًى ورحمةً.

اللهم ذكّرني منه ما نسيت، وعلّمني منه ما جهلت، وارزقني تلاوته آناء الليل وأطراف النهار، واجعله لي حُجّةً يا رب العالمين.

اللهم اجعل القرآن ربيع قلوبنا، ونور صدورنا، وجلاء أحزاننا، وذهاب همومنا.

اللهم أصلح لي ديني الذي هو عصمة أمري، وأصلح لي دنياي التي فيها معاشي، وأصلح لي آخرتي التي فيها معادي، واجعل الحياة زيادةً لي في كل خير، واجعل الموت راحةً لي من كل شر.

اللهم اجعل خير عمري آخره، وخير عملي خواتمه، وخير أيامي يوم ألقاك.

وصلّى الله وسلّم على نبيّنا محمد، وعلى آله وصحبه أجمعين.''';

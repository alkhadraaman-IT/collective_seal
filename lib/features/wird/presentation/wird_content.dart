import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/errors/failure.dart';
import '../../../core/theme/app_colors.dart';
import '../../home/domain/home_state.dart';
import '../../home/presentation/widgets/home_ui.dart';
import '../domain/wird_use_cases.dart';
import 'wird_action.dart';
import 'wird_visuals.dart';

class WirdContent extends StatefulWidget {
  const WirdContent({
    super.key,
    required this.assignment,
    required this.journal,
    required this.offline,
    required this.onNote,
    required this.onRead,
    required this.onHelp,
    this.onClaim,
    this.onVolunteerRead,
  });

  final HomeKhatma assignment;
  final WirdJournal journal;
  final bool offline;
  final Future<Failure?> Function(String) onNote;
  final Future<Failure?> Function() onRead;
  final Future<Failure?> Function() onHelp;
  final Future<Failure?> Function(int)? onClaim;
  final Future<Failure?> Function(int)? onVolunteerRead;

  @override
  State<WirdContent> createState() => _WirdContentState();
}

class _WirdContentState extends State<WirdContent> {
  bool _busy = false;
  int _revision = 0;
  Failure? _noteError;

  Future<void> _saveNote(String note) async {
    final revision = ++_revision;
    final failure = await widget.onNote(note);
    if (mounted && revision == _revision && _noteError != failure) {
      setState(() => _noteError = failure);
    }
  }

  Future<void> _run(Future<Failure?> Function() action) async {
    if (_busy) return;
    setState(() => _busy = true);
    final failure = await action();
    if (!mounted) return;
    setState(() => _busy = false);
    if (failure != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(failure.message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final card = widget.assignment;
    final enabled = card.canRead && !_busy;
    final assignments = card.volunteerAssignments
        .where((row) => row.canClaim || row.readerUid == card.memberUid)
        .toList();
    return LayoutBuilder(
      builder: (context, constraints) {
        final padding = EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h);
        return SingleChildScrollView(
          padding: padding,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: (constraints.maxHeight - padding.vertical).clamp(
                0.0,
                double.infinity,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 16.h,
              children: [
                WirdAssignment(card: card),
                WirdPanel(
                  padding: 16,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 8.h,
                    children: [
                      Text(
                        'ملاحظاتك',
                        style: homeText(15, 20, colors.ink, strong: true),
                      ),
                      TextFormField(
                        initialValue: widget.journal.note,
                        onChanged: _saveNote,
                        minLines: 4,
                        maxLines: 4,
                        style: homeText(15, 24, colors.ink),
                        decoration: InputDecoration(
                          hintText:
                              'دوّن خواطرك أو تأملاتك الشخصية حول هذا الجزء...',
                          hintStyle: homeText(15, 24, colors.muted),
                          errorText: _noteError?.message,
                          filled: true,
                          fillColor: colors.background,
                          contentPadding: EdgeInsets.all(12.r),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.r),
                            borderSide: BorderSide(color: colors.outline),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 12.h,
                  children: [
                    if (widget.offline)
                      const Text('أنت غير متصل • يتم الحفظ محليًا'),
                    if (card.pendingSync)
                      const Text('القراءة في انتظار المزامنة'),
                    if (card.syncError case final error?) Text(error),
                    WirdAction(
                      icon: 'done',
                      label: card.isDone ? 'تم تسجيل القراءة' : 'تم القراءة',
                      onPressed: enabled ? () => _run(widget.onRead) : null,
                    ),
                    WirdAction(
                      icon: 'help',
                      label: widget.journal.helpPending
                          ? 'طلب المساعدة في انتظار المزامنة'
                          : 'اقرأ عني (للمساعدة)',
                      onPressed: enabled && !widget.journal.helpPending
                          ? () => _run(widget.onHelp)
                          : null,
                    ),
                  ],
                ),
                if (assignments.isNotEmpty)
                  WirdPanel(
                    padding: 16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      spacing: 8.h,
                      children: [
                        Text(
                          'التطوع للقراءة',
                          style: homeText(15, 20, colors.ink, strong: true),
                        ),
                        if (widget.offline &&
                            assignments.any((row) => row.canClaim))
                          const Text('يلزم الاتصال بالإنترنت للتطوع.'),
                        for (final row in assignments)
                          Row(
                            children: [
                              Expanded(
                                child: Text('الجزء ${homeNumber(row.juz)}'),
                              ),
                              if (row.isDone)
                                const Text('تم تسجيل القراءة')
                              else if (row.canClaim)
                                TextButton(
                                  onPressed:
                                      _busy ||
                                          widget.offline ||
                                          widget.onClaim == null
                                      ? null
                                      : () => _run(
                                          () => widget.onClaim!(row.slot),
                                        ),
                                  child: const Text('تطوع للقراءة'),
                                )
                              else
                                TextButton(
                                  onPressed:
                                      _busy || widget.onVolunteerRead == null
                                      ? null
                                      : () => _run(
                                          () =>
                                              widget.onVolunteerRead!(row.slot),
                                        ),
                                  child: const Text('تم القراءة'),
                                ),
                            ],
                          ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

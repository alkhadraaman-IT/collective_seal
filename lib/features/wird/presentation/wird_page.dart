import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/errors/failure.dart';
import '../../../core/theme/app_colors.dart';
import '../../home/domain/home_state.dart';
import '../../home/presentation/home_notifier.dart';
import '../../home/presentation/widgets/home_ui.dart';
import '../../member_management/presentation/member_roster_notifier.dart';
import 'wird_notifier.dart';
import 'wird_content.dart';
import 'wird_visuals.dart';

class WirdPage extends ConsumerWidget {
  const WirdPage({super.key, required this.khatmaId, this.onManageMembers});
  final String khatmaId;
  final void Function(BuildContext, String)? onManageMembers;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final home = ref.watch(homeProvider);
    final snapshot = home.asData?.value;
    HomeKhatma? card;
    for (final entry in snapshot?.khatmas ?? const <HomeKhatma>[]) {
      if (entry.khatma.id == khatmaId) card = entry;
    }
    final assignment = card;
    final manageMembers = onManageMembers;
    final isAdmin =
        manageMembers != null &&
        assignment != null &&
        ref.watch(rosterSessionProvider).asData?.value ==
            assignment.khatma.adminId;
    final colors = context.colors;
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        centerTitle: true,
        toolbarHeight: 64.h,
        leadingWidth: 72.w,
        backgroundColor: colors.header,
        foregroundColor: colors.onHeader,
        leading: IconButton(
          tooltip: 'رجوع',
          onPressed: () => Navigator.maybePop(context),
          icon: const WirdIcon('back', 24),
        ),
        actions: [
          if (isAdmin)
            IconButton(
              tooltip: 'إدارة الأعضاء',
              icon: Icon(Icons.group, size: 24.r),
              onPressed: () => manageMembers(context, khatmaId),
            ),
        ],
        title: Text(
          assignment == null || assignment.cycle.number == 0
              ? 'وردي'
              : 'الجزء ${homeNumber(assignment.cycle.juzFor(assignment.slot))}',
          style: homeText(18, 28, colors.onHeader, strong: true),
        ),
      ),
      body: SafeArea(
        top: false,
        child: home.when(
          skipLoadingOnRefresh: false,
          loading: () => const WirdSkeleton(),
          error: (error, _) =>
              _error(context, error, () => ref.invalidate(homeProvider)),
          data: (data) {
            if (assignment == null || assignment.cycle.number == 0) {
              return Center(
                child: Text(
                  data.isOffline
                      ? 'أنت غير متصل. لا يوجد ورد محفوظ.'
                      : 'لا يوجد ورد متاح لهذه الختمة الآن.',
                ),
              );
            }
            final key = (
              khatmaId: khatmaId,
              uid: assignment.memberUid,
              cycle: assignment.cycle.number,
            );
            final journal = ref.watch(wirdProvider(key));
            final actions = ref.read(wirdProvider(key).notifier);
            final help = data.isOffline
                ? null
                : ref.watch(wirdHelpFeedProvider(key));
            return journal.when(
              loading: () => const WirdSkeleton(),
              error: (error, _) => _error(
                context,
                error,
                () => ref.invalidate(wirdProvider(key)),
              ),
              data: (value) => WirdContent(
                key: ValueKey(key),
                assignment: assignment,
                journal: value,
                offline: data.isOffline,
                onNote: actions.saveNote,
                onRead: actions.markRead,
                helpFeed: help?.asData?.value,
                helpFeedError: help?.hasError ?? false,
                onRetryHelpFeed: () =>
                    ref.invalidate(wirdHelpFeedProvider(key)),
                onHelp: actions.requestHelp,
                onClaimHelp: actions.claimHelp,
                onFulfillHelp: actions.fulfillHelp,
                onClaim: actions.claimVacancy,
                onVolunteerRead: actions.markVolunteerRead,
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _error(BuildContext context, Object error, VoidCallback retry) =>
      Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(error is Failure ? error.message : 'تعذّر فتح الورد.'),
            TextButton(onPressed: retry, child: const Text('إعادة المحاولة')),
          ],
        ),
      );
}

class WirdSkeleton extends StatelessWidget {
  const WirdSkeleton({super.key});

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'جارٍ تحميل الورد',
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
      child: Column(
        children: [
          for (final height in [254, 182, 52])
            Container(
              height: height.h,
              margin: EdgeInsets.only(bottom: 24.h),
              decoration: BoxDecoration(
                color: context.colors.control,
                borderRadius: BorderRadius.circular(16.r),
              ),
            ),
        ],
      ),
    ),
  );
}

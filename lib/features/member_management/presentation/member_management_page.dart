import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/errors/failure.dart';
import '../../../core/theme/app_colors.dart';
import '../../home/presentation/widgets/home_ui.dart';
import '../domain/member_roster.dart';
import '../domain/member_roster_use_cases.dart';
import 'member_roster_content.dart';
import 'member_roster_notifier.dart';
import 'roster_icon.dart';
import 'roster_status.dart';

class MemberManagementPage extends ConsumerWidget {
  const MemberManagementPage({super.key, required this.khatmaId});

  final String khatmaId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        centerTitle: true,
        toolbarHeight: 64.h,
        leadingWidth: 72.w,
        backgroundColor: colors.primary,
        foregroundColor: colors.surface,
        leading: IconButton(
          tooltip: 'رجوع',
          onPressed: () => Navigator.maybePop(context),
          icon: const RosterIcon('back', 24),
        ),
        title: Text(
          'إدارة الأعضاء',
          style: homeText(18, 28, colors.surface, strong: true),
        ),
      ),
      body: SafeArea(
        top: false,
        child: ref
            .watch(rosterSessionProvider)
            .when(
              loading: () => const RosterSkeleton(),
              error: (_, _) => RosterMessage(
                'تعذّر التحقق من الحساب.',
                retry: () => ref.invalidate(rosterSessionProvider),
              ),
              data: (uid) => uid == null
                  ? const RosterMessage(
                      'إدارة الأعضاء متاحة لمسؤول الختمة فقط.',
                    )
                  : _RosterBody(roster: (khatmaId: khatmaId, adminId: uid)),
            ),
      ),
    );
  }
}

class _RosterBody extends ConsumerWidget {
  const _RosterBody({required this.roster});

  final RosterKey roster;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final connectionProvider = rosterConnectionProvider(roster);
    final cacheProvider = memberRosterProvider(roster);
    final connection = ref.watch(connectionProvider);
    final cache = ref.watch(cacheProvider);

    void retry() {
      ref.invalidate(connectionProvider);
      if (cache.hasError) ref.invalidate(cacheProvider);
    }

    if (connection.error == rosterAccessDenied ||
        cache.error == rosterAccessDenied) {
      return RosterMessage(rosterAccessDenied.message);
    }

    final offline = connection.value == RosterConnection.offline;
    final refreshError = connection.hasError
        ? _errorText(connection.error)
        : null;

    return cache.when(
      skipLoadingOnReload: true,
      loading: () => const RosterSkeleton(),
      error: (error, _) => RosterMessage(_errorText(error), retry: retry),
      data: (snapshot) {
        if (snapshot == null) {
          if (connection.isLoading ||
              connection.value == RosterConnection.online) {
            return const RosterSkeleton();
          }
          return RosterMessage(
            refreshError ?? 'أنت غير متصل. لا توجد قائمة أعضاء محفوظة.',
            retry: retry,
          );
        }
        return MemberRosterContent(
          snapshot: snapshot,
          filtering: ref.watch(memberSearchProvider(roster)).isNotEmpty,
          onSearch: ref.read(memberSearchProvider(roster).notifier).update,
          status:
              refreshError ??
              (offline ? 'أنت غير متصل. تُعرض القائمة المحفوظة.' : null),
          onRetry: retry,
          onRefresh: () async {
            try {
              final _ = await ref.refresh(connectionProvider.future);
            } on Failure {
              // The provider exposes the message to the screen.
            }
          },
        );
      },
    );
  }
}

String _errorText(Object? error) =>
    error is Failure ? error.message : 'تعذّر فتح قائمة الأعضاء.';

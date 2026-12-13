import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/errors/failure.dart';
import 'account_notifier.dart';
import 'account_profile_card.dart';

class AccountProfileSection extends ConsumerWidget {
  const AccountProfileSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(accountProvider);
    return profile.when(
      loading: () => const AccountProfileCard(),
      error: (error, _) => Column(
        children: [
          Text(error is Failure ? error.message : 'تعذّر تحميل بيانات الحساب.'),
          TextButton(
            onPressed: () => ref.invalidate(accountProvider),
            child: const Text('إعادة المحاولة'),
          ),
        ],
      ),
      data: (profile) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8.h,
        children: [
          AccountProfileCard(profile: profile),
          if (profile.isOffline) const Text('أنت غير متصل بالإنترنت.'),
        ],
      ),
    );
  }
}

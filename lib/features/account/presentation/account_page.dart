import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/errors/failure.dart';
import '../../home/presentation/widgets/home_navigation.dart';
import '../domain/account_profile.dart';
import 'account_notifier.dart';
import 'account_profile_card.dart';
import 'account_menu.dart';
import 'account_widgets.dart';

class AccountPage extends ConsumerStatefulWidget {
  const AccountPage({
    super.key,
    required this.onOpenPrayer,
    this.onOpenDestination,
  });

  final void Function(BuildContext) onOpenPrayer;
  final void Function(BuildContext, HomeDestination)? onOpenDestination;

  @override
  ConsumerState<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends ConsumerState<AccountPage> {
  bool _signingOut = false;

  void _message(String message) => ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));

  void _soon() => _message('قريباً');

  void _open(HomeDestination destination) {
    if (_signingOut) return;
    switch (destination) {
      case HomeDestination.home:
        Navigator.pop(context);
      case HomeDestination.prayer:
        widget.onOpenPrayer(context);
      case HomeDestination.account:
        return;
      case HomeDestination.stats:
      case HomeDestination.appearance:
      case HomeDestination.help:
        final onOpen = widget.onOpenDestination;
        if (onOpen == null) {
          _soon();
        } else {
          onOpen(context, destination);
        }
      default:
        _soon();
    }
  }

  Future<void> _signOut() async {
    if (_signingOut) return;
    setState(() => _signingOut = true);
    final account = ref.read(accountProvider.notifier);
    try {
      final status = await account.signOut();
      if (!mounted) return;
      if (status == AccountSignOut.confirmationRequired) {
        final discard = await confirmAccountSignOut(context);
        if (!mounted) return;
        if (discard != true) {
          unawaited(account.retrySync());
          return;
        }
        await account.signOut(discardPending: true);
      }
      if (mounted) Navigator.popUntil(context, ModalRoute.withName('/'));
    } on Failure catch (failure) {
      if (mounted) _message(failure.message);
    } finally {
      if (mounted) setState(() => _signingOut = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(accountProvider);
    return Scaffold(
      drawer: Drawer(
        child: SafeArea(
          child: ListView(
            children: [
              for (final destination in [
                HomeDestination.home,
                HomeDestination.prayer,
              ])
                ListTile(
                  title: Text(destination.label),
                  onTap: () {
                    Navigator.pop(context);
                    _open(destination);
                  },
                ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: HomeBottomBar(
        selected: HomeDestination.account,
        iconFor: (destination) => AccountIcon('nav_${destination.icon}', 24),
        onOpen: _open,
      ),
      body: Column(
        children: [
          HomeHeader(
            title: 'حسابي',
            menuIcon: const AccountIcon('header_menu', 24),
            notificationIcon: const AccountIcon('header_bell', 24),
            onOpen: _open,
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.all(16.r),
              children: [
                profile.when(
                  loading: () => const AccountProfileCard(),
                  error: (error, _) => Column(
                    children: [
                      Text(
                        error is Failure
                            ? error.message
                            : 'تعذّر تحميل بيانات الحساب.',
                      ),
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
                      if (profile.isOffline)
                        const Text('أنت غير متصل بالإنترنت.'),
                    ],
                  ),
                ),
                SizedBox(height: 16.h),
                AccountMenu(
                  onOpen: _signingOut ? null : _open,
                  onSignOut: _signingOut ? null : _signOut,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

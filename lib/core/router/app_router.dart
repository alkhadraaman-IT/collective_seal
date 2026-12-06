import 'package:flutter/material.dart';

import '../../features/account/presentation/account_page.dart';
import '../../features/home/presentation/home_page.dart';
import '../../features/home/presentation/widgets/home_navigation.dart';
import '../../features/khatma/presentation/create_khatma_page.dart';
import '../../features/member_management/presentation/member_management_page.dart';
import '../../features/prayer_reminder/presentation/prayer_reminder_page.dart';
import '../../features/wird/presentation/wird_page.dart';
import '../auth/sign_in_for_khatma.dart';
import '../di/injection_container.dart';
import '../widgets/khatma_sign_in_dialog.dart';

abstract final class AppRouter {
  static const createKhatma = '/khatmas/create';
  static const prayerReminder = '/prayer-reminder';
  static const account = '/account';
  static const memberManagement = '/khatmas/members';

  static final routes = <String, WidgetBuilder>{
    '/': (_) => const HomePage(
      onOpen: _openHomeDestination,
      onOpenKhatma: _openKhatmaDetails,
    ),
    createKhatma: (_) => const CreateKhatmaPage(),
    prayerReminder: (_) => const PrayerReminderPage(),
    account: (_) => AccountPage(
      onOpenPrayer: (context) {
        Navigator.pushNamed(context, prayerReminder);
      },
    ),
  };

  static void _openHomeDestination(
    BuildContext context,
    HomeDestination destination,
  ) {
    switch (destination) {
      case HomeDestination.home:
        return;
      case HomeDestination.create:
        _openCreation(context);
      case HomeDestination.prayer:
        Navigator.pushNamed(context, prayerReminder);
      case HomeDestination.account:
        _openAccount(context);
      case HomeDestination.join:
      case HomeDestination.stats:
      case HomeDestination.notifications:
        _unavailable(context);
    }
  }

  static void _openKhatmaDetails(BuildContext context, String khatmaId) {
    Navigator.push<void>(
      context,
      MaterialPageRoute(
        settings: const RouteSettings(name: '/wird'),
        builder: (_) => WirdPage(
          khatmaId: khatmaId,
          onManageMembers: _openMemberManagement,
        ),
      ),
    );
  }

  static void _openMemberManagement(BuildContext context, String khatmaId) {
    Navigator.push<void>(
      context,
      MaterialPageRoute(
        settings: const RouteSettings(name: memberManagement),
        builder: (_) => MemberManagementPage(khatmaId: khatmaId),
      ),
    );
  }

  static void _unavailable(BuildContext context) => ScaffoldMessenger.of(
    context,
  ).showSnackBar(const SnackBar(content: Text('هذه الصفحة غير متاحة حالياً.')));

  static Future<void> _openCreation(BuildContext context) async {
    if (!await _requireSession(context) || !context.mounted) return;
    await Navigator.pushNamed(context, createKhatma);
  }

  static Future<void> _openAccount(BuildContext context) async {
    if (!services.isRegistered<SignInForKhatma>()) {
      _unavailable(context);
      return;
    }
    if (!await _requireSession(context) || !context.mounted) return;
    await Navigator.pushNamed(context, account);
  }

  static Future<bool> _requireSession(BuildContext context) async {
    if (!services.isRegistered<SignInForKhatma>()) return true;
    final signIn = services<SignInForKhatma>();
    if (signIn.hasSession) return true;
    return await showDialog<bool>(
          context: context,
          builder: (_) => KhatmaSignInDialog(signIn: signIn),
        ) ==
        true;
  }
}

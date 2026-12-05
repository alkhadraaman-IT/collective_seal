import 'package:flutter/material.dart';

import '../../features/khatma/presentation/create_khatma_page.dart';
import '../auth/sign_in_for_khatma.dart';
import '../di/injection_container.dart';
import '../widgets/khatma_sign_in_dialog.dart';

abstract final class AppRouter {
  static const createKhatma = '/khatmas/create';

  static final routes = <String, WidgetBuilder>{
    '/': (context) => Scaffold(
      appBar: AppBar(title: const Text('ختمة')),
      body: Center(
        child: FilledButton(
          onPressed: () => _openCreation(context),
          child: const Text('إنشاء ختمة'),
        ),
      ),
    ),
    createKhatma: (_) => const CreateKhatmaPage(),
  };

  static Future<void> _openCreation(BuildContext context) async {
    if (services.isRegistered<SignInForKhatma>()) {
      final signIn = services<SignInForKhatma>();
      if (!signIn.hasSession) {
        final signedIn = await showDialog<bool>(
          context: context,
          builder: (_) => KhatmaSignInDialog(signIn: signIn),
        );
        if (signedIn != true || !context.mounted) return;
      }
    }
    await Navigator.pushNamed(context, createKhatma);
  }
}

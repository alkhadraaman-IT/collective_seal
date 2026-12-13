import 'package:flutter/material.dart';

import '../auth/sign_in_for_khatma.dart';
import '../di/injection_container.dart';
import '../widgets/khatma_sign_in_dialog.dart';

Future<bool> requireRouteSession(BuildContext context) async {
  if (!services.isRegistered<SignInForKhatma>()) return true;
  final signIn = services<SignInForKhatma>();
  if (signIn.hasSession) return true;
  return await showDialog<bool>(
        context: context,
        builder: (_) => KhatmaSignInDialog(signIn: signIn),
      ) ==
      true;
}

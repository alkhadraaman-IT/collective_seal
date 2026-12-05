import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../auth/sign_in_for_khatma.dart';
import '../errors/failure.dart';
import 'form_field_label.dart';

class KhatmaSignInDialog extends StatefulWidget {
  const KhatmaSignInDialog({required this.signIn, super.key});

  final SignInForKhatma signIn;

  @override
  State<KhatmaSignInDialog> createState() => _KhatmaSignInDialogState();
}

class _KhatmaSignInDialogState extends State<KhatmaSignInDialog> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_email.text.trim().isEmpty || _password.text.isEmpty) {
      setState(() => _error = 'أدخل البريد الإلكتروني وكلمة المرور.');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.signIn(email: _email.text.trim(), password: _password.text);
      if (mounted) Navigator.of(context).pop(true);
    } on Failure catch (failure) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = failure.message;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('تسجيل الدخول'),
    scrollable: true,
    content: AutofillGroup(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12.h,
        children: [
          TextField(
            controller: _email,
            textDirection: TextDirection.ltr,
            keyboardType: TextInputType.emailAddress,
            autofillHints: const [AutofillHints.email],
            decoration: appFieldDecoration(context, hint: 'البريد الإلكتروني'),
          ),
          TextField(
            controller: _password,
            obscureText: true,
            autofillHints: const [AutofillHints.password],
            decoration: appFieldDecoration(context, hint: 'كلمة المرور'),
          ),
          if (_error case final error?)
            Semantics(liveRegion: true, child: Text(error)),
        ],
      ),
    ),
    actions: [
      TextButton(
        onPressed: _busy ? null : () => Navigator.pop(context),
        child: const Text('إلغاء'),
      ),
      FilledButton(
        onPressed: _busy ? null : _submit,
        child: Text(_busy ? 'جارٍ تسجيل الدخول' : 'دخول'),
      ),
    ],
  );
}

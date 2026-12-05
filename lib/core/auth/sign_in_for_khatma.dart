import 'package:firebase_auth/firebase_auth.dart';

import '../errors/failure.dart';
import '../utils/app_logger.dart';

class SignInForKhatma {
  const SignInForKhatma(this._auth);

  final FirebaseAuth _auth;

  bool get hasSession => _auth.currentUser != null;
  Stream<String?> get sessions =>
      _auth.authStateChanges().map((user) => user?.uid).distinct();

  Future<void> call({required String email, required String password}) async {
    AppLogger.log('🚀 Executing: SignInForKhatma');
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
    } on FirebaseAuthException catch (error) {
      throw Failure(switch (error.code) {
        'network-request-failed' => 'اتصل بالإنترنت لتسجيل الدخول.',
        'invalid-email' => 'أدخل عنوان بريد إلكتروني صالحًا.',
        _ => 'تعذّر تسجيل الدخول. تحقّق من بيانات حسابك.',
      });
    }
  }
}

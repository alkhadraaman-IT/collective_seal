import 'dart:async';

import '../errors/failure.dart';
import '../utils/app_logger.dart';

final class SessionToken {
  const SessionToken._(this.uid, this.generation);

  final String uid;
  final int generation;
}

final class StaleSession implements Exception {
  const StaleSession();
}

class SessionCoordinator {
  SessionCoordinator(this._currentUid, Stream<String?> authChanges)
    : _token = _currentUid() == null
          ? null
          : SessionToken._(_currentUid()!, 0) {
    _auth = authChanges.listen((uid) {
      if (uid != _token?.uid) _rotate(uid, 'auth changed');
      _observeAuth();
    }, onError: (Object _) => _rotate(_currentUid(), 'auth stream failed'));
  }

  final String? Function() _currentUid;
  final _changes = StreamController<SessionToken?>.broadcast();
  late final StreamSubscription<String?> _auth;
  SessionToken? _token;
  int _generation = 0;
  bool _signingOut = false;
  bool _signingIn = false;
  String? _cleanupUid;
  String? get cleanupUid => _cleanupUid;
  SessionToken? get _visible => _token?.uid == _cleanupUid ? null : _token;

  Stream<SessionToken?> get sessions => Stream<SessionToken?>.multi((output) {
    final subscription = _changes.stream.listen(output.add);
    output.add(_visible);
    output.onCancel = subscription.cancel;
  }).distinct();

  SessionToken? capture(String? uid, String operation) {
    _observeAuth();
    final token = _visible;
    if (uid != null && !_signingOut && token?.uid == uid) return token;
    AppLogger.log('SessionCoordinator: admission closed for $operation');
    return null;
  }

  bool allows(SessionToken token, String operation) {
    final valid = sameSession(token) && !_signingOut && _visible == token;
    if (!valid) {
      AppLogger.log(
        'SessionCoordinator: ignored $operation for generation '
        '${token.generation} (current $_generation, paused $_signingOut)',
      );
    }
    return valid;
  }

  void validate(SessionToken token, String operation) {
    if (!allows(token, operation)) throw const StaleSession();
  }

  bool sameSession(SessionToken token) {
    _observeAuth();
    return identical(_token, token);
  }

  bool beginSignOut() {
    if (_signingOut || _signingIn) return false;
    _signingOut = true;
    AppLogger.log('SessionCoordinator: sign-out admission closed');
    return true;
  }

  bool beginSignIn() {
    if (_signingOut || _signingIn) return false;
    _signingIn = true;
    return true;
  }

  void endSignIn() {
    _signingIn = false;
    _observeAuth();
  }

  SessionToken invalidateForSignOut(SessionToken token) {
    if (!sameSession(token)) {
      throw const Failure('تغيّر الحساب. حاول مجددًا.');
    }
    _rotate(token.uid, 'sign-out discard');
    return _token!;
  }

  void requireCleanup(String uid) {
    _cleanupUid = uid;
    AppLogger.log('SessionCoordinator: cache fenced pending cleanup');
  }

  void finishCleanup() {
    final uid = _cleanupUid;
    _cleanupUid = null;
    if (_token?.uid == uid) _rotate(uid, 'cache cleanup completed');
  }

  void endSignOut() {
    _observeAuth();
    _signingOut = false;
    _changes.add(_visible);
    AppLogger.log('SessionCoordinator: sign-out admission reopened');
  }

  void _observeAuth() {
    final uid = _currentUid();
    if (uid != _token?.uid) _rotate(uid, 'current auth changed');
  }

  void _rotate(String? uid, String reason) {
    _generation++;
    _token = uid == null ? null : SessionToken._(uid, _generation);
    AppLogger.log('SessionCoordinator: generation $_generation ($reason)');
    if (!_signingOut) _changes.add(_visible);
  }

  Future<void> close() async {
    await _auth.cancel();
    await _changes.close();
  }
}

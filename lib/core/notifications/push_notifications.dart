import 'dart:async';
import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../auth/session_coordinator.dart';
import '../utils/app_logger.dart';

const _channel = AndroidNotificationChannel(
  'khatma_updates',
  'إشعارات الختمة',
  importance: Importance.high,
);

@pragma('vm:entry-point')
Future<void> handleBackgroundPush(RemoteMessage message) async {
  // FCM already presents notification payloads in the background.
  if (message.notification != null) return;
  await Firebase.initializeApp();
  final uid = FirebaseAuth.instance.currentUser?.uid;
  if (!_targets(message, uid)) return;
  final plugin = FlutterLocalNotificationsPlugin();
  await _initializeLocalNotifications(plugin);
  await _showPush(plugin, message);
}

bool _targets(RemoteMessage message, String? uid) {
  final recipients = message.data['recipientUids'];
  if (uid == null || recipients is! String) return false;
  try {
    final decoded = jsonDecode(recipients);
    return decoded is List && decoded.contains(uid);
  } on FormatException {
    return false;
  }
}

Future<void> _initializeLocalNotifications(
  FlutterLocalNotificationsPlugin plugin,
) async {
  await plugin.initialize(
    settings: const InitializationSettings(
      android: AndroidInitializationSettings('ic_prayer_notification'),
      iOS: DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      ),
    ),
  );
  await plugin
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >()
      ?.createNotificationChannel(_channel);
}

Future<void> _showPush(
  FlutterLocalNotificationsPlugin plugin,
  RemoteMessage message,
) async {
  final title = message.notification?.title ?? message.data['title'];
  final body = message.notification?.body ?? message.data['body'];
  if (title is! String || body is! String) return;
  final id = message.data['id'];
  final number = id is String && id.length >= 7
      ? int.tryParse(id.substring(0, 7), radix: 16)
      : null;
  await plugin.show(
    id: number ?? (message.messageId ?? body).hashCode,
    title: title,
    body: body,
    notificationDetails: const NotificationDetails(
      android: AndroidNotificationDetails(
        'khatma_updates',
        'إشعارات الختمة',
        importance: Importance.high,
        priority: Priority.high,
      ),
      iOS: DarwinNotificationDetails(
        presentAlert: true,
        presentBanner: true,
        presentList: true,
        presentSound: true,
      ),
    ),
  );
}

final class PushNotifications with WidgetsBindingObserver {
  PushNotifications(this._messaging, this._firestore, this._sessions);

  static bool get supported =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  final FirebaseMessaging _messaging;
  final FirebaseFirestore _firestore;
  final SessionCoordinator _sessions;
  final _local = FlutterLocalNotificationsPlugin();
  SessionToken? _session;
  StreamSubscription<SessionToken?>? _accountChanges;
  StreamSubscription<String>? _tokenChanges;
  StreamSubscription<RemoteMessage>? _messages;
  Future<void>? _localReady;
  Future<void>? _sync;
  bool _syncAgain = false;
  bool _askedForPermission = false;
  ({String uid, String token})? _registered;

  void start() {
    if (_accountChanges != null) return;
    FirebaseMessaging.onBackgroundMessage(handleBackgroundPush);
    WidgetsBinding.instance.addObserver(this);
    _accountChanges = _sessions.sessions.listen((session) {
      _session = session;
      _scheduleSync();
    });
    // The Firestore contract stores a registration token.
    // ignore: deprecated_member_use
    _tokenChanges = _messaging.onTokenRefresh.listen(
      (_) => _scheduleSync(),
      onError: (Object _) => AppLogger.log('Push token refresh failed'),
    );
    _messages = FirebaseMessaging.onMessage.listen((message) {
      unawaited(_showForeground(message));
    });
    unawaited(_prepareLocalNotifications());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _scheduleSync();
  }

  Future<void> _prepareLocalNotifications() async {
    try {
      await (_localReady ??= _initializeLocalNotifications(_local));
    } on Exception {
      _localReady = null;
      AppLogger.log('Push notification initialization failed');
    }
  }

  Future<void> _showForeground(RemoteMessage message) async {
    final session = _session;
    if (session == null || !_targets(message, session.uid)) return;
    try {
      await _prepareLocalNotifications();
      if (_sessions.allows(session, 'foreground push')) {
        await _showPush(_local, message);
      }
    } on Exception {
      AppLogger.log('Foreground push display failed');
    }
  }

  void _scheduleSync() {
    if (_sync != null) {
      _syncAgain = true;
      return;
    }
    final session = _session;
    if (session == null) return;
    _sync = _syncToken(session).whenComplete(() {
      _sync = null;
      if (_syncAgain) {
        _syncAgain = false;
        _scheduleSync();
      }
    });
  }

  Future<void> _syncToken(SessionToken session) async {
    if (!_sessions.allows(session, 'push token registration')) return;
    try {
      var settings = await _messaging.getNotificationSettings();
      // Android 13 reports denied before the first prompt as well as after denial.
      final canPrompt =
          settings.authorizationStatus == AuthorizationStatus.notDetermined ||
          (defaultTargetPlatform == TargetPlatform.android &&
              settings.authorizationStatus == AuthorizationStatus.denied);
      if (canPrompt && !_askedForPermission) {
        if (!_sessions.allows(session, 'push permission')) return;
        _askedForPermission = true;
        settings = await _messaging.requestPermission();
      }
      final granted =
          settings.authorizationStatus == AuthorizationStatus.authorized ||
          settings.authorizationStatus == AuthorizationStatus.provisional;
      if (!granted) return;

      if (defaultTargetPlatform == TargetPlatform.iOS) {
        await _messaging.setForegroundNotificationPresentationOptions();
        for (
          var attempt = 0;
          await _messaging.getAPNSToken() == null;
          attempt++
        ) {
          if (attempt == 9 || !_sessions.allows(session, 'APNs registration')) {
            return;
          }
          await Future<void>.delayed(const Duration(seconds: 1));
        }
      }
      // ignore: deprecated_member_use
      final token = await _messaging.getToken();
      if (token == null ||
          token.isEmpty ||
          !_sessions.allows(session, 'push token write')) {
        return;
      }

      _registered = (uid: session.uid, token: token);
      await _profile(session.uid)
          .set({'fcmToken': token}, SetOptions(merge: true))
          .timeout(const Duration(seconds: 8));
    } on Exception {
      AppLogger.log('Push token registration failed');
    }
  }

  DocumentReference<Map<String, dynamic>> _profile(String uid) =>
      _firestore.collection('users').doc(uid);

  Future<void> unregister(String uid) async {
    final registration = _registered;
    _registered = null;
    try {
      await Future.wait([
        // ignore: deprecated_member_use
        _messaging.deleteToken(),
        if (registration != null && registration.uid == uid)
          _firestore.runTransaction((transaction) async {
            final ref = _profile(uid);
            final profile = await transaction.get(ref);
            if (profile.data()?['fcmToken'] == registration.token) {
              transaction.update(ref, {'fcmToken': FieldValue.delete()});
            }
          }, timeout: const Duration(seconds: 3)),
      ]).timeout(const Duration(seconds: 3));
    } on Exception {
      AppLogger.log('Push token cleanup pending at sign-out');
    }
  }

  Future<void> dispose() async {
    WidgetsBinding.instance.removeObserver(this);
    await _accountChanges?.cancel();
    await _tokenChanges?.cancel();
    await _messages?.cancel();
  }
}

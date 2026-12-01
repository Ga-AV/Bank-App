import 'dart:convert';
import 'dart:io';

import 'package:bank_app/core/router/app_router.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../firebase_options.dart';

class NotificationService {
  NotificationService._();

  static final NotificationService instance = NotificationService._();

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  static const String _demoFraudAlertsTopic = 'fraud_alerts_demo';

  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  static const AndroidNotificationChannel _channel = AndroidNotificationChannel(
    'important_notifications',
    'Important Notifications',
    description: 'Notifications about important events.',
    importance: Importance.high,
  );

  Future<void> initialize() async {
    await _requestPermission();

    await _initializeLocalNotifications();

    await _createAndroidChannel();

    await _registerToken();

    await _subscribeToFraudTopics();

    _listenToTokenRefresh();

    _listenToForegroundMessages();

    _listenToNotificationTap();

    await _handleInitialMessage();
  }

  Future<void> _requestPermission() async {
    final settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      announcement: false,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
    );

    debugPrint(
      'Notification permission: '
      '${settings.authorizationStatus}',
    );
  }

  Future<void> _initializeLocalNotifications() async {
    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );

    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );

    const initializationSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _localNotifications.initialize(
      settings: initializationSettings,
      onDidReceiveNotificationResponse: _onLocalNotificationTapped,
    );
  }

  Future<void> _createAndroidChannel() async {
    if (!Platform.isAndroid) {
      return;
    }

    final androidPlugin = _localNotifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();

    await androidPlugin?.createNotificationChannel(_channel);
  }

  Future<void> _registerToken() async {
    try {
      if (Platform.isIOS) {
        final apnsToken = await _messaging.getAPNSToken();

        if (apnsToken == null) {
          debugPrint('APNs token not available yet.');
          return;
        }
      }

      final token = await _messaging.getToken();

      debugPrint('FCM TOKEN: $token');
    } catch (e) {
      debugPrint('Error getting FCM token: $e');
    }
  }

  void _listenToTokenRefresh() {
    _messaging.onTokenRefresh.listen((token) {
      debugPrint('FCM TOKEN REFRESHED: $token');

      _subscribeToFraudTopics();
    });
  }

  Future<void> _subscribeToFraudTopics() async {
    try {
      await _messaging.subscribeToTopic(_demoFraudAlertsTopic);
      debugPrint('Subscribed to topic: $_demoFraudAlertsTopic');

      final userId = _auth.currentUser?.uid;
      if (userId != null && userId.isNotEmpty) {
        final userTopic = 'fraud_alerts_user_$userId';
        await _messaging.subscribeToTopic(userTopic);
        debugPrint('Subscribed to topic: $userTopic');
      }
    } catch (error) {
      debugPrint('Failed subscribing to fraud topics: $error');
    }
  }

  void _listenToForegroundMessages() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      debugPrint('Foreground notification received.');

      debugPrint(
        'Title: '
        '${message.notification?.title}',
      );

      debugPrint(
        'Body: '
        '${message.notification?.body}',
      );

      debugPrint('Data: ${message.data}');

      await _showLocalNotification(message);
    });
  }

  Future<void> _showLocalNotification(RemoteMessage message) async {
    final notification = message.notification;

    if (notification == null) {
      return;
    }

    const androidDetails = AndroidNotificationDetails(
      'important_notifications',
      'Important Notifications',
      channelDescription: 'Notifications about important events.',
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _localNotifications.show(
      id: message.hashCode,
      title: notification.title,
      body: notification.body,
      notificationDetails: notificationDetails,
      payload: jsonEncode(message.data),
    );
  }

  void _listenToNotificationTap() {
    FirebaseMessaging.onMessageOpenedApp.listen(_handleMessage);
  }

  Future<void> _handleInitialMessage() async {
    final message = await _messaging.getInitialMessage();

    if (message != null) {
      _handleMessage(message);
    }
  }

  void _handleMessage(RemoteMessage message) {
    debugPrint('Notification tapped.');

    debugPrint('Data: ${message.data}');

    final route = _extractRoute(message.data);
    if (route != null) {
      appRouter.go(route);
    }
  }

  void _onLocalNotificationTapped(NotificationResponse response) {
    debugPrint('Local notification tapped.');

    debugPrint('Payload: ${response.payload}');

    final payload = response.payload;
    if (payload == null || payload.isEmpty) {
      return;
    }

    try {
      final decoded = jsonDecode(payload) as Map<String, dynamic>;
      final route = _extractRoute(decoded);
      if (route != null) {
        appRouter.go(route);
      }
    } catch (error) {
      debugPrint('Failed to parse local notification payload: $error');
    }
  }

  String? _extractRoute(Map<String, dynamic> data) {
    final explicitRoute = data['route']?.toString();
    if (explicitRoute == '/security-center' ||
        explicitRoute == 'security-center') {
      return '/security-center';
    }

    final type = data['type']?.toString();
    if (type == 'fraud_alert') {
      return '/security-center';
    }

    return null;
  }
}

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  debugPrint(
    'Background notification received: '
    '${message.messageId}',
  );

  debugPrint('Title: ${message.notification?.title}');

  debugPrint('Body: ${message.notification?.body}');

  debugPrint('Data: ${message.data}');
}

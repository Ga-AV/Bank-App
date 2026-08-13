import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../firebase_options.dart';

class NotificationService {
  NotificationService._();

  static final NotificationService instance = NotificationService._();

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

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
    });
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
      payload: message.data.toString(),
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
  }

  void _onLocalNotificationTapped(NotificationResponse response) {
    debugPrint('Local notification tapped.');

    debugPrint('Payload: ${response.payload}');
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

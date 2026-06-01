import 'dart:async';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_provider_architecture/core/utils/app_logger.dart';

/// Service managing push notifications and local notifications.
class NotificationService {
  final FirebaseMessaging _fcm = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  // Stream controller to broadcast received messages to the presentation layer
  final StreamController<RemoteMessage> _messageStreamController =
      StreamController<RemoteMessage>.broadcast();

  Stream<RemoteMessage> get onMessageReceived =>
      _messageStreamController.stream;

  /// Initialize notification channel settings, FCM, and listeners.
  Future<void> initialize() async {
    // 1. Request OS permissions for iOS/Android 13+
    await requestPermissions();

    // 2. Initialize local notifications
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings iosSettings =
        DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const InitializationSettings initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _localNotifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onLocalNotificationClicked,
    );

    // 3. Create Android notification channel (required for heads-up notifications)
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'high_importance_channel',
      'High Importance Notifications',
      description: 'This channel is used for important notifications.',
      importance: Importance.max,
      playSound: true,
    );

    await _localNotifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);

    // 4. Setup FCM listeners
    _setupFCMListeners(channel);
  }

  /// Request notification permissions.
  Future<bool> requestPermissions() async {
    final settings = await _fcm.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );
    AppLogger.info(
      'Notification permission status: ${settings.authorizationStatus}',
    );
    return settings.authorizationStatus == AuthorizationStatus.authorized;
  }

  /// Get the Firebase Cloud Messaging Token.
  Future<String?> getFCMToken() async {
    try {
      final token = await _fcm.getToken();
      AppLogger.info('FCM Token: $token');
      return token;
    } catch (e) {
      AppLogger.error('Failed to get FCM Token', error: e);
      return null;
    }
  }

  /// Listen for token refresh events.
  Stream<String> get onTokenRefresh => _fcm.onTokenRefresh;

  /// Set up listeners for foreground, background, and clicked notifications.
  void _setupFCMListeners(AndroidNotificationChannel channel) {
    // Foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      AppLogger.info(
        'Foreground notification received: ${message.notification?.title}',
      );
      _messageStreamController.add(message);

      final RemoteNotification? notification = message.notification;
      final AndroidNotification? android = message.notification?.android;

      if (notification != null && android != null) {
        _localNotifications.show(
          notification.hashCode,
          notification.title,
          notification.body,
          NotificationDetails(
            android: AndroidNotificationDetails(
              channel.id,
              channel.name,
              channelDescription: channel.description,
              icon: android.smallIcon,
              importance: Importance.max,
              priority: Priority.high,
            ),
          ),
          payload: message.data.toString(),
        );
      }
    });

    // When the app is opened directly from a notification click
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      AppLogger.info(
        'Notification clicked to open app: ${message.notification?.title}',
      );
      _handleNotificationClick(message.data);
    });

    // Check if the app was terminated and opened by a notification
    _fcm.getInitialMessage().then((RemoteMessage? message) {
      if (message != null) {
        AppLogger.info(
          'App launched from terminated state via notification: ${message.notification?.title}',
        );
        _handleNotificationClick(message.data);
      }
    });
  }

  /// Handle callback when a local notification is clicked.
  void _onLocalNotificationClicked(NotificationResponse response) {
    AppLogger.info('Local notification clicked payload: ${response.payload}');
    // Parse response.payload if needed and handle
  }

  /// Central routing for notification interactions.
  void _handleNotificationClick(Map<String, dynamic> data) {
    // Implement deep linking or routing navigation based on notification payload
    AppLogger.info('Notification action data: $data');
  }

  /// Clean up streams.
  void dispose() {
    _messageStreamController.close();
  }
}

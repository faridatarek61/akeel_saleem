import 'dart:developer';
import 'package:akel_saleem/core/notification/firebase_notifications/notification_service.dart';
import 'package:akel_saleem/features/shared_features/notification/view/screens/notification_screen.dart';
import 'package:akel_saleem/main.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class MessagingConfig {
  static final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();

  static const AndroidNotificationChannel channel = AndroidNotificationChannel(
    'high_importance_channel',
    'High Importance Notifications',
    description: 'This channel is used for important notifications.',
    importance: Importance.max,
    playSound: true,
  );

  static Future<void> createNotificationChannel() async {
    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }

  static Future<void> initFirebaseMessaging() async {
    await createNotificationChannel();

    final messaging = FirebaseMessaging.instance;

    await flutterLocalNotificationsPlugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(),
      ),
      onDidReceiveNotificationResponse: (response) {
        log('Notification clicked: ${response.payload}');
      },
    );

    await loadStoredNotifications();

    FirebaseMessaging.onMessage.listen((event) async {
      try {
        await addNotification(event);
        final notification = event.notification;
        if (notification == null) return;

        await flutterLocalNotificationsPlugin.show(
          id: notification.hashCode,
          title: notification.title,
          body: notification.body,
          notificationDetails: NotificationDetails(
            android: AndroidNotificationDetails(
              'high_importance_channel',
              'High Importance Notifications',
              channelDescription:
                  'This channel is used for important notifications.',
              importance: Importance.max,
              priority: Priority.high,
              icon: '@mipmap/ic_launcher',
              styleInformation: BigTextStyleInformation(
                notification.body ?? '',
                contentTitle: notification.title,
              ),
            ),
            iOS: const DarwinNotificationDetails(),
          ),
        );
      } catch (e) {
        log('Error showing notification: $e');
      }
    });

    messaging.getInitialMessage().then(_open);
    FirebaseMessaging.onMessageOpenedApp.listen(_open);

    messaging.onTokenRefresh.listen(_saveToFirestore);
    saveUserFCMToken();
  }

  static Future<void> _open(RemoteMessage? message) async {
    if (message == null) return;
    await addNotification(message);

    final context = navigatorKey.currentContext;
    if (context != null && context.mounted) {
      handleNotification(context, message.data);
    }
  }

  @pragma('vm:entry-point')
  static Future<void> messageHandler(RemoteMessage message) async {
    await addNotificationFromBackground(message);
    log('Background message: ${message.notification?.body}');
  }

  static Future<void> saveUserFCMToken() async {
    final id = await NotificationService.getFcmId();
    if (id != null) await _saveToFirestore(id);
  }

  static Future<void> _saveToFirestore(String id) async {
    debugPrint('FCM TOKEN: $id');
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;

      await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
        'fcmToken': id,
      }, SetOptions(merge: true));
    } catch (e) {
      log('Failed to save FCM ID: $e');
    }
  }
}


Future<void> sendNotification({
  required String token,
  required String title,
  required String body,
  required Map<String, dynamic> data,
}) async {
  log('sendNotification skipped: sending must be done by the backend');
}

void handleNotification(BuildContext context, Map<String, dynamic> data) {
  final chatId = data['chatId'] as String?;
  final otherUid = data['otherUid'] as String?;
  final myUid = FirebaseAuth.instance.currentUser?.uid;
  if (myUid == null || chatId == null || otherUid == null) return;

  Navigator.pushNamed(
    context,
    'ChatScreen',
    arguments: {
      'chatId': chatId,
      'myUid': myUid,
      'otherUid': otherUid,
      'otherName': data['otherName'] as String? ?? 'chat'.tr(),
      'otherFcmToken': data['otherFcmToken'] as String?,
    },
  );
}
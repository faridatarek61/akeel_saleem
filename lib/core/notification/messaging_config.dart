import 'dart:convert';
import 'dart:developer';
import 'package:akel_saleem/main.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:googleapis_auth/auth_io.dart' as auth;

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

    FirebaseMessaging messaging = FirebaseMessaging.instance;

    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );

    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings initializationSettingsIOS =
        DarwinInitializationSettings(
      requestSoundPermission: true,
      requestBadgePermission: true,
      requestAlertPermission: true,
    );

    const InitializationSettings initializationSettings =
        InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );

    await flutterLocalNotificationsPlugin.initialize(
      settings: initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        log('Notification clicked: ${response.payload}');
      },
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      log('User granted notification permission');
    }

    await saveUserFCMToken();

    messaging.onTokenRefresh.listen((newToken) async {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
          'fcmToken': newToken,
        }, SetOptions(merge: true));
      }
    });

    FirebaseMessaging.onMessage.listen((RemoteMessage event) async {
      log('Foreground message received');
      try {
        RemoteNotification? notification = event.notification;
        if (notification == null) return;

        await flutterLocalNotificationsPlugin.show(
          id: notification.hashCode,
          title: notification.title,
          body: notification.body,
          notificationDetails: const NotificationDetails(
            android: AndroidNotificationDetails(
              'high_importance_channel',
              'High Importance Notifications',
              channelDescription:
                  'This channel is used for important notifications.',
              importance: Importance.max,
              priority: Priority.high,
              icon: '@mipmap/ic_launcher',
            ),
            iOS: DarwinNotificationDetails(
              presentAlert: true,
              presentBadge: true,
              presentSound: true,
            ),
          ),
        );
      } catch (err) {
        log('Error showing notification: $err');
      }
    });

    FirebaseMessaging.instance
        .getInitialMessage()
        .then((RemoteMessage? message) {
      final context = navigatorKey.currentContext;
      if (message != null && context != null) {
        handleNotification(context, message.data);
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      final context = navigatorKey.currentContext;
      if (context != null) {
        handleNotification(context, message.data);
      }
    });
  }

  @pragma('vm:entry-point')
  static Future<void> messageHandler(RemoteMessage message) async {
    log('Background message received: ${message.notification?.body}');
  }

  static Future<void> saveUserFCMToken() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;

      final token = await FirebaseMessaging.instance.getToken();
      if (token != null) {
        await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
          'fcmToken': token,
        }, SetOptions(merge: true));
        log('FCM Token saved successfully: $token');
      }
    } catch (e) {
      log('Failed to save FCM token: $e');
    }
  }
}

Future<String> getAccessToken() async {
  final jsonString = await rootBundle.loadString(
    'assets/notification_key/chatapp-81f08-705a6cef7d4f.json',
  );

  final accountCredentials =
      auth.ServiceAccountCredentials.fromJson(jsonString);

  final scopes = ['https://www.googleapis.com/auth/firebase.messaging'];
  final client = await auth.clientViaServiceAccount(accountCredentials, scopes);

  final token = client.credentials.accessToken.data;
  client.close();
  return token;
}

Future<void> sendNotification({
  required String token,
  required String title,
  required String body,
  required Map<String, dynamic> data,
}) async {
  if (token.trim().isEmpty) return;

  final dio = Dio();
  String projectId = 'chatapp-81f08';
  try {
    final jsonString = await rootBundle.loadString(
      'assets/notification_key/chatapp-81f08-705a6cef7d4f.json',
    );
    final keyMap = jsonDecode(jsonString);
    if (keyMap['project_id'] != null) {
      projectId = keyMap['project_id'];
    }
  } catch (_) {}

  final String fcmUrl =
      'https://fcm.googleapis.com/v1/projects/$projectId/messages:send';

  try {
    final String accessToken = await getAccessToken();

    final stringData =
        data.map((key, value) => MapEntry(key, value.toString()));

    final response = await dio.post(
      fcmUrl,
      options: Options(
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $accessToken',
        },
      ),
      data: {
        'message': {
          'token': token,
          'notification': {
            'title': title,
            'body': body,
          },
          'data': stringData,
          'android': {
            'priority': 'HIGH',
            'notification': {
              'channel_id': 'high_importance_channel',
              'click_action': 'FLUTTER_NOTIFICATION_CLICK',
            },
          },
          'apns': {
            'payload': {
              'aps': {
                'content-available': 1,
                'sound': 'default',
              },
            },
          },
        },
      },
    );

    if (response.statusCode == 200) {
      log('Notification sent successfully to: $token');
    }
  } on DioException catch (e) {
    log('Failed to send notification: ${e.response?.data ?? e.message}');
  } catch (e) {
    log('Error sending notification: $e');
  }
}

void handleNotification(BuildContext context, Map<String, dynamic> data) {
  final chatId = data['chatId'] as String?;
  final otherUid = data['otherUid'] as String?;
  final otherName = data['otherName'] as String? ?? 'chat'.tr();
  final otherFcmToken = data['otherFcmToken'] as String?;

  final myUid = FirebaseAuth.instance.currentUser?.uid;
  if (myUid == null || chatId == null || otherUid == null) return;

  Navigator.pushNamed(
    context,
    'ChatScreen',
    arguments: {
      'chatId': chatId,
      'myUid': myUid,
      'otherUid': otherUid,
      'otherName': otherName,
      'otherFcmToken': otherFcmToken,
    },
  );
}

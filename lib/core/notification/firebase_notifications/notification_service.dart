import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

class NotificationService {
  static Future<String?> getFcmId() async {
    try {
      final messaging = FirebaseMessaging.instance;
      await messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );

      return await messaging.getToken();
    } catch (e) {
      debugPrint('FCM ERROR: $e');
      return null;
    }
  }
}
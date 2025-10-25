import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:humhum_admin/misc/const.dart';

class FirebaseServices {
  Future<void> initialize(String language, FirebaseOptions options) async {
    try {
      await Firebase.initializeApp(options: options);

      FirebaseMessaging messaging = FirebaseMessaging.instance;

      NotificationSettings settings = await messaging.requestPermission(
        alert: true,
        announcement: false,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );

      if (language == Const.arabic) {
        await messaging.subscribeToTopic(Const.allOperatorsArabicTopic);
        await messaging.unsubscribeFromTopic(Const.allOperatorsEnglishTopic);
      } else {
        await messaging.unsubscribeFromTopic(Const.allOperatorsArabicTopic);
        await messaging.subscribeToTopic(Const.allOperatorsEnglishTopic);
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<String?> getToken() async {
    try {
      return await FirebaseMessaging.instance
          .getToken(vapidKey: Const.webPushKey);
    } catch (e) {
      debugPrint(e.toString());
    }

    return null;
  }
}

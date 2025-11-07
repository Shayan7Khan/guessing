// import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:logger/logger.dart';
import 'dart:io' show Platform;

class NotificationsService {
  final log = Logger();
  final _fcm = FirebaseMessaging.instance;
  String? fcmToken;

  ///
  ///Initializing Notification services that includes FLN, ANDROID NOTIFICATION CHANNEL setting
  ///FCM NOTIFICATION SETTINGS, and also listeners for OnMessage and for onMessageOpenedApp
  ///
  initConfigure() async {
    log.d("@initFCMConfigure/started");

    // Request notification permissions before attempting token retrieval
    final settings = await _fcm.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    log.d('Notification permission status: ${settings.authorizationStatus}');

    // On iOS, APNS token may not be available on simulator or before APNS registration
    try {
      if (Platform.isIOS) {
        final apnsToken = await _fcm.getAPNSToken();
        if (apnsToken == null) {
          log.w('[FCM] APNS token not available yet. Skipping FCM getToken on iOS.');
        } else {
          fcmToken = await _fcm.getToken();
          log.d("FCM TOKEN (iOS) =======-======>$fcmToken");
        }
      } else {
        // Android/Web: proceed normally
        fcmToken = await _fcm.getToken();
        log.d("FCM TOKEN =======-======>$fcmToken");
      }
    } catch (e) {
      // Handle specific firebase_messaging apns-token-not-set error gracefully
      final message = e.toString();
      if (message.contains('apns-token-not-set')) {
        log.w('[FCM] APNS token not set yet. This is expected on iOS simulator or before registration.');
      } else {
        log.e('[FCM] Error while fetching FCM token: $e');
      }
    }

    ///
    ///now initializing the listeners
    ///
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {});

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {});

    // Listeners for foreground and when the app is opened via a notification
    }

  // print('User granted permission: ${settings.authorizationStatus}');

  onNotificationClick(String payload) {
    log.d('Payload / notification data message is ====>  $payload');
    // Get.to(() => NotificationScreen2(hostUserId));
  }

  Future<String?> getFcmToken() async {
    try {
      if (Platform.isIOS) {
        final apnsToken = await _fcm.getAPNSToken();
        if (apnsToken == null) {
          log.w('[FCM] getFcmToken: APNS token not available, returning null');
          return null;
        }
      }
      return await _fcm.getToken();
    } catch (e) {
      final message = e.toString();
      if (message.contains('apns-token-not-set')) {
        log.w('[FCM] getFcmToken: APNS token not set');
        return null;
      }
      log.e('[FCM] getFcmToken error: $e');
      return null;
    }
  }
}

///
///received notification model class for ios didNotificationReceived callback
///
class ReceivedNotification {
  final int? id;
  final String? title;
  final String? body;
  final String? payload;

  ReceivedNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.payload,
  });
}

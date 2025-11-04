import 'package:get/get.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/material.dart';

class NotificationController extends GetxController {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  var lastMessage = ''.obs;
  var token = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeNotifications();
  }

  Future<void> _initializeNotifications() async {
    await Firebase.initializeApp();

    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const InitializationSettings settings = InitializationSettings(
      android: androidSettings,
    );
    await _flutterLocalNotificationsPlugin.initialize(settings);

    await _messaging.requestPermission(alert: true, badge: true, sound: true);

    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    token.value = await _messaging.getToken() ?? '';
    print("📱 FCM Token: ${token.value}");
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      final notification = message.notification;
      if (notification != null) {
        lastMessage.value =
            "${notification.title ?? ''}\n${notification.body ?? ''}";
        if (Get.isSnackbarOpen) {
          Get.closeAllSnackbars();
        }

        WidgetsBinding.instance.addPostFrameCallback((_) {
          Get.snackbar(
            notification.title ?? "Notifikasi",
            notification.body ?? "Pesan baru diterima",
            snackPosition: SnackPosition.TOP,
            backgroundColor: Colors.blueAccent.withOpacity(0.9),
            colorText: Colors.white,
            borderRadius: 12,
            margin: const EdgeInsets.all(12),
            icon: const Icon(Icons.notifications, color: Colors.white),
            duration: const Duration(seconds: 3),
          );
        });

        _showLocalNotification(notification);
      }
    });
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print("📲 Notifikasi ditekan! Data: ${message.data}");
    });
  }

  static Future<void> _firebaseMessagingBackgroundHandler(
    RemoteMessage message,
  ) async {
    await Firebase.initializeApp();
    print("📩 Background message: ${message.messageId}");
  }

  Future<void> _showLocalNotification(RemoteNotification notification) async {
    const androidDetails = AndroidNotificationDetails(
      'default_channel',
      'General Notifications',
      channelDescription: 'Notifikasi umum aplikasi',
      importance: Importance.high,
      priority: Priority.high,
    );

    const platformDetails = NotificationDetails(android: androidDetails);

    await _flutterLocalNotificationsPlugin.show(
      0,
      notification.title,
      notification.body,
      platformDetails,
    );
  }
}

import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

class MyNotificationService {
  static Future<void> initialize() async {
    await AwesomeNotifications().initialize(
      null,
      [
        NotificationChannel(
          channelKey: 'eman_alerts',
          channelName: 'Eman Notifications',
          channelDescription: 'Notification channel for my project',
          defaultColor: Colors.deepPurple,
          ledColor: Colors.white,
          importance: NotificationImportance.Max,
          channelShowBadge: true,
          onlyAlertOnce: true,
          criticalAlerts: true,
        )
      ],
      debug: true,
    );

    await FirebaseMessaging.instance.requestPermission();

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      showNotification(
        title: message.notification?.title ?? "رسالة جديدة",
        body: message.notification?.body ?? "اضغط للتفاصيل",
      );
    });
  }

  static Future<void> showNotification({required String title, required String body}) async {
    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: DateTime.now().millisecond,
        channelKey: 'eman_alerts',
        title: title,
        body: body,
        notificationLayout: NotificationLayout.Default,
        backgroundColor: Colors.white,
      ),
    );
  }
}
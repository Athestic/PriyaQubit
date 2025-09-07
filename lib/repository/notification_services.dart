import 'dart:developer';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/material.dart';
import 'package:firebasepractice/UI/message_screen.dart';
import 'package:firebasepractice/main.dart';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
FlutterLocalNotificationsPlugin();

// High-importance channel
Future<void> createNotificationChannel() async {
  const AndroidNotificationChannel channel = AndroidNotificationChannel(
    'high_importance_channel',
    'High Importance Notifications',
    description: 'This channel is for important notifications.',
    importance: Importance.max,
    playSound: true,
  );

  await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<
      AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(channel);
}

// Initialize local notifications
Future<void> initLocalNotifications() async {
  const AndroidInitializationSettings androidInit =
  AndroidInitializationSettings('logo');

  final InitializationSettings initSettings =
  InitializationSettings(android: androidInit);

  // Handle tap
  await flutterLocalNotificationsPlugin.initialize(
    initSettings,
    onDidReceiveNotificationResponse: (details) {
      final payload = details.payload;
      if (payload != null && payload.isNotEmpty) {
        final parts = payload.split('|');
        if (navigatorKey.currentState != null) {
          navigatorKey.currentState!.push(
            MaterialPageRoute(
              builder: (_) => MessageScreen(
                appBarTitle: 'Notification',
                messageTitle: parts[0],
                messageBody: parts[1],
              ),
            ),
          );
        }
      }
    },
  );
}

// Background handler
@pragma('vm:entry-point')
Future<void> backgroundHandler(RemoteMessage message) async {
  if (message.data.isNotEmpty) {
    log("BG Data Message: ${message.data}");
    await showNotification(message);
  }
}

// Show notification
Future<void> showNotification(RemoteMessage message) async {
  const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
    'high_importance_channel',
    'High Importance Notifications',
    channelDescription: 'This channel is for important notifications.',
    importance: Importance.max,
    priority: Priority.high,
    fullScreenIntent: true,
  );

  const NotificationDetails platformDetails = NotificationDetails(android: androidDetails);

  final dataTitle = message.data['title'] ?? message.notification?.title ?? '';
  final dataBody = message.data['body'] ?? message.notification?.body ?? '';

  await flutterLocalNotificationsPlugin.show(
    0,
    message.notification?.title ?? "No Title",
    message.notification?.body ?? "No Body",
    platformDetails,
    payload: "$dataTitle|$dataBody",
  );
}

class NotificationServices {
  static Future<void> initialize() async {
    await createNotificationChannel();
    await initLocalNotifications();

    NotificationSettings settings =
    await FirebaseMessaging.instance.requestPermission();

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      FirebaseMessaging.onBackgroundMessage(backgroundHandler);

      FirebaseMessaging.onMessage.listen((message) async {
        if (message.data.isNotEmpty || message.notification != null) {
          await showNotification(message);
        }
      });

      FirebaseMessaging.onMessageOpenedApp.listen((message) {
        final dataTitle = message.data['title'] ?? message.notification?.title ?? '';
        final dataBody = message.data['body'] ?? message.notification?.body ?? '';

        if (navigatorKey.currentState != null) {
          navigatorKey.currentState!.push(
            MaterialPageRoute(
              builder: (_) => MessageScreen(
                appBarTitle: 'Notification',
                messageTitle: dataTitle,
                messageBody: dataBody,
              ),
            ),
          );
        }
      });

      log("Notifications Authorized");
    } else {
      log("Notifications Not Authorized");
    }
  }
}

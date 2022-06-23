import 'dart:async';

import 'package:cs2go_app/firebase/setup.dart';
import 'package:cs2go_app/pages/browser/message_handler/page_switcher.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

mixin FirebaseMessagingReceiver<T extends StatefulWidget> on State<T> {
  StreamSubscription<dynamic>? _foregroundSubscription;
  StreamSubscription<dynamic>? _openAppSubscription;
  @override
  void initState() {
    super.initState();

    // FirebaseMessaging.instance
    //     .getInitialMessage()
    //     .then((RemoteMessage? message) {
    //   if (message == null) {
    //     return;
    //   }
    //   handleMessage(message);
    // });

    _foregroundSubscription =
        FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      RemoteNotification? notification = message.notification;
      AndroidNotification? android = message.notification?.android;
      if (notification != null && android != null) {
        flutterLocalNotificationsPlugin.show(
          notification.hashCode,
          notification.title,
          notification.body,
          NotificationDetails(
            android: AndroidNotificationDetails(
              channel.id,
              channel.name,
              icon: '@mipmap/launcher_icon',
            ),
          ),
        );
      }
    });

    _openAppSubscription =
        FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      handleMessage(message);
    });
  }

  void dispose() {
    _foregroundSubscription?.cancel();
    _openAppSubscription?.cancel();
    super.dispose();
  }

  handleMessage(RemoteMessage message) {
    final action = message.data['action'] as String?;
    if (action == null) {
      return;
    }
    PageSwitcher(context).switchByStringMessage(action);
  }
}

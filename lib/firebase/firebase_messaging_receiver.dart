import 'dart:async';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/firebase/setup.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/browser/message_handler/page_switcher.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

mixin FirebaseMessagingReceiver<T extends StatefulWidget> on State<T> {
  StreamSubscription<dynamic>? _foregroundSubscription;
  StreamSubscription<dynamic>? _openAppSubscription;

  @override
  void initState() {
    super.initState();
    _setupFirebaseMessaging();
  }

  void dispose() {
    _foregroundSubscription?.cancel();
    _openAppSubscription?.cancel();
    super.dispose();
  }

  _setupFirebaseMessaging() async {
    await setupFirebase();
    _setupMessageHandler();
  }

  _setupMessageHandler() async {
    final hasPermission = await checkIfHasPushPermission();
    if (!hasPermission) {
      return;
    }

    /// 历史消息暂时不处理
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
      if (notification != null &&
          android != null &&
          androidNotificationChannel != null) {
        flutterLocalNotificationsPlugin.show(
          notification.hashCode,
          notification.title,
          notification.body,
          NotificationDetails(
            android: AndroidNotificationDetails(
              androidNotificationChannel!.id,
              androidNotificationChannel!.name,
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

    FirebaseMessaging.instance.onTokenRefresh.listen((event) {
      checkIfNeedsUpdateUserPushToken(event);
    });
  }

  handleMessage(RemoteMessage message) {
    final action = message.data['action'] as String?;
    if (action == null) {
      return;
    }
    PageSwitcher(context).switchByStringMessage(action);
  }

  /// 更新用户的推送token
  /// 若 [token] 为空，会从FirebaseMessaging拉取最新的
  checkIfNeedsUpdateUserPushToken(String? token) async {
    if (!defaultUserModel.login() ||
        (token != null && defaultUserModel.user?.fcmToken == token)) {
      return;
    }
    String? uploadToken = token;
    if (uploadToken == null) {
      try {
        uploadToken = await FirebaseMessaging.instance.getToken();
      } catch (e) {
        EventTracker.unifiedReporting(
            "fetch_fcm_token_fail", {"error": e.toString(), "phase": "fetch"});
        Log.e(e);
      }
    }
    if (uploadToken == null) {
      return;
    }
    try {
      final resp = await BaseNetWork.instance.openapi
          .getAccountApi()
          .modifyFCMToken(fcmToken: uploadToken);
      if (resp.data!.code == 0) {
        EventTracker.unifiedReporting(
            "fetch_fcm_token_success", {"token": uploadToken});
      } else {
        EventTracker.unifiedReporting("fetch_fcm_token_fail",
            {"error": resp.data!.msg, "phase": "server"});
      }
    } catch (e) {
      EventTracker.unifiedReporting(
          "fetch_fcm_token_fail", {"error": e.toString(), "phase": "upload"});
    }
  }
}

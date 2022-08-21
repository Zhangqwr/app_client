import 'dart:async';

import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:cs2go_app/firebase/messaging_decoder.dart';
import 'package:cs2go_app/firebase/setup.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/browser/message_handler/page_switcher.dart';
import 'package:cs2go_app/provider/global.p.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/tool/event_tracker_messaging.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../api/api.dart';

mixin FirebaseMessagingReceiver<T extends StatefulWidget> on State<T> {
  StreamSubscription<dynamic>? _foregroundSubscription;
  StreamSubscription<dynamic>? _tokenRefreshSubscription;
  StreamSubscription<dynamic>? _firebaseMessagingTapSubscription;
  StreamSubscription<dynamic>? _localMessagingTapSubscription;

  @override
  void initState() {
    super.initState();
    _setupFirebaseMessaging();
  }

  void dispose() {
    _foregroundSubscription?.cancel();
    _firebaseMessagingTapSubscription?.cancel();
    _tokenRefreshSubscription?.cancel();
    _localMessagingTapSubscription?.cancel();
    super.dispose();
  }

  _setupFirebaseMessaging() async {
    await setupFirebase();
    _setupMessageHandler();
    // _initIDFA();
  }

  /// 初始化idfa。
  /// 重新安装应用，通知弹窗会导致idfa弹窗不会出现。
  _initIDFA() async {
    final TrackingStatus status =
        await AppTrackingTransparency.trackingAuthorizationStatus;
    // If the system can show an authorization request dialog
    if (status == TrackingStatus.notDetermined) {
      await AppTrackingTransparency.requestTrackingAuthorization();
    }

    final uuid = await AppTrackingTransparency.getAdvertisingIdentifier();
    Log.d(uuid);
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
              channelDescription: androidNotificationChannel!.description,
              icon: '@mipmap/launcher_icon',
            ),
          ),
          payload: MessagingDecoder().decode(message.data),
        );
      }
    });

    /// firebase_messaging 框架点击推送回调
    _firebaseMessagingTapSubscription =
        FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      final m = MessagingDecoder().decode(message.data);
      handleMessage(m);
      EventTrackerMessage.revealNotification(m);
    });

    /// Android依赖的前台推送
    _localMessagingTapSubscription = selectNotificationSubject.listen((value) {
      handleMessage(value);
      EventTrackerMessage.revealNotification(value);
    });

    _tokenRefreshSubscription =
        FirebaseMessaging.instance.onTokenRefresh.listen((event) async {
      defaultGlobalStore.pushToken = event;

      /// 避免403错误
      if (defaultUserModel.login()) {
        await BaseNetWork.instance.openapi
            .getAccountApi()
            .modifyFCMToken(fcmToken: event);
      }
    });
  }

  handleMessage(String? message) {
    if (message == null) {
      return;
    }
    PageSwitcher(context).switchByStringMessage(message);
  }
}

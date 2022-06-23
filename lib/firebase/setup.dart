import 'package:cs2go_app/env_config.dart';
import 'package:cs2go_app/firebase/firebase_options.dart' as FirebaseOptions;
import 'package:cs2go_app/firebase/firebase_options_dev.dart'
    as DevFirebaseOptions;
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, TargetPlatform;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

Future<Null> setupFirebase() async {
  await _init();
  final hasPermission = await _requirePushPermission();
  if (!hasPermission) {
    return;
  }

  _setupBackgroundMessagingHandler();
  await _setupIOS();
  await _setupAndroid();
}

/// Create a [AndroidNotificationChannel] for heads up notifications
late AndroidNotificationChannel channel;

/// Initialize the [FlutterLocalNotificationsPlugin] package.
late FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin;
_setupAndroid() async {
  if (TargetPlatform.android != defaultTargetPlatform) {
    return;
  }
  channel = const AndroidNotificationChannel(
    'high_importance_channel', // id
    'High Importance Notifications', // title
    importance: Importance.high,
  );
  flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

  /// Create an Android Notification Channel.
  ///
  /// We use this channel in the `AndroidManifest.xml` file to override the
  /// default FCM channel to enable heads up notifications.
  await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(channel);
}

Future<void> _setupIOS() async {
  if (TargetPlatform.iOS != defaultTargetPlatform) {
    return;
  }

  /// Update the iOS foreground notification presentation options to allow
  /// heads up notifications.
  await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
    alert: true,
    badge: true,
    sound: true,
  );
}

Future<void> _setupBackgroundMessagingHandler() async {
  FirebaseMessaging.onBackgroundMessage(_backgroundMessagingHandler);
}

/// Define a top-level named handler which background/terminated messages will
/// call.
///
/// To verify things are working, check out the native platform logs.
Future<void> _backgroundMessagingHandler(RemoteMessage message) async {
  // If you're going to use other Firebase services in the background, such as Firestore,
  // make sure you call `initializeApp` before using other Firebase services.
  await _init();
  print('Handling a background message ${message.messageId}');
}

Future<bool> _requirePushPermission() async {
  NotificationSettings settings =
      await FirebaseMessaging.instance.requestPermission(
    alert: true,
    announcement: false,
    badge: true,
    carPlay: false,
    criticalAlert: false,
    provisional: false,
    sound: true,
  );
  switch (settings.authorizationStatus) {
    case AuthorizationStatus.authorized:
      return true;
    default:
      return false;
  }
}

Future<FirebaseApp> _init() async {
  return Firebase.initializeApp(
    options: Env.envConfig.isDebugMode
        ? DevFirebaseOptions.DefaultFirebaseOptions.currentPlatform
        : FirebaseOptions.DefaultFirebaseOptions.currentPlatform,
  );
}

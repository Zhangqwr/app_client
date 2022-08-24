import 'package:cs2go_app/env_config.dart';
import 'package:cs2go_app/firebase/firebase_options.dart' as FirebaseOptions;
import 'package:cs2go_app/firebase/firebase_options_dev.dart'
    as DevFirebaseOptions;
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:rxdart/subjects.dart';

/// 配置firebase，会阻塞APP，请在页面绘制之后调用
Future<Null> setupFirebase() async {
  final hasPermission = await _requirePushPermission();
  if (!hasPermission) {
    return;
  }

  _setupBackgroundMessagingHandler();
  await _setupIOS();
  await _setupAndroid();
}

/// Create a [AndroidNotificationChannel] for heads up notifications
AndroidNotificationChannel? androidNotificationChannel;

/// Initialize the [FlutterLocalNotificationsPlugin] package.
final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

/// Android端的前台推送点击信号
final BehaviorSubject<String?> selectNotificationSubject =
    BehaviorSubject<String?>();
_setupAndroid() async {
  if (kIsWeb ||
      TargetPlatform.android != defaultTargetPlatform ||
      androidNotificationChannel != null) {
    return;
  }

  androidNotificationChannel = const AndroidNotificationChannel(
    'high_importance_channel', // id
    'High Importance Notifications', // title
    description: 'This channel is used for important notifications.',
    importance: Importance.high,
  );

  await flutterLocalNotificationsPlugin.initialize(
    InitializationSettings(
      android: AndroidInitializationSettings("@mipmap/launcher_icon"),
    ),
    onSelectNotification: (notification) {
      selectNotificationSubject.add(notification);
    },
  );

  /// Create an Android Notification Channel.
  ///
  /// We use this channel in the `AndroidManifest.xml` file to override the
  /// default FCM channel to enable heads up notifications.
  await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(androidNotificationChannel!);
}

Future<void> _setupIOS() async {
  if (kIsWeb || TargetPlatform.iOS != defaultTargetPlatform) {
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
  await initFirebase();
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

/// 检查授权状态
Future<bool> checkIfHasPushPermission() async {
  final settings = await FirebaseMessaging.instance.getNotificationSettings();
  return settings.authorizationStatus == AuthorizationStatus.authorized;
}

/// 初始化框架，不进行具体配置。配置延迟到APP进入主页
Future<FirebaseApp> initFirebase() async {
  return Firebase.initializeApp(
    options: Env.envConfig.isDebugMode
        ? DevFirebaseOptions.DefaultFirebaseOptions.currentPlatform
        : FirebaseOptions.DefaultFirebaseOptions.currentPlatform,
  );
}

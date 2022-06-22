import 'package:cs2go_app/env_config.dart';
import 'package:cs2go_app/firebase/background_messaging_handler.dart';
import 'package:cs2go_app/firebase/firebase_options.dart' as FirebaseOptions;
import 'package:cs2go_app/firebase/firebase_options_dev.dart'
    as DevFirebaseOptions;
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

Future<Null> setupFirebase() async {
  await Firebase.initializeApp(
    options: Env.envConfig.isDebugMode
        ? DevFirebaseOptions.DefaultFirebaseOptions.currentPlatform
        : FirebaseOptions.DefaultFirebaseOptions.currentPlatform,
  );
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
  switch (settings.authorizationStatus) {
    case AuthorizationStatus.authorized:
      FirebaseMessaging.onBackgroundMessage(backgroundMessagingHandler);

      /// Update the iOS foreground notification presentation options to allow
      /// heads up notifications.
      await FirebaseMessaging.instance
          .setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      );
      break;
    case AuthorizationStatus.denied:
      // TODO: Handle this case.
      break;
    case AuthorizationStatus.notDetermined:
      // TODO: Handle this case.
      break;
    case AuthorizationStatus.provisional:
      // TODO: Handle this case.
      break;
  }
}

import 'dart:isolate';

import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

///
/// 奔溃统计不支持web
/// https://firebase.google.com/docs/flutter/setup?platform=web
///

///
/// 奔溃统计不支持web
/// https://firebase.google.com/docs/flutter/setup?platform=web
///

onZoneError(dynamic exception, StackTrace? stack) {
  if (kIsWeb) {
    Log.e(exception.toString());
    Log.e(stack.toString());
    return;
  }
  FirebaseCrashlytics.instance.recordError(
    exception,
    stack,
    fatal: true,
  );
}

listenFlutterError() {
  if (kIsWeb) {
    FlutterError.onError = (FlutterErrorDetails flutterErrorDetails) {
      Log.e(flutterErrorDetails.exception);
      Log.e(flutterErrorDetails.stack.toString());
    };
    return;
  }
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
}

listenIsolateError() {
  Isolate.current.addErrorListener(RawReceivePort((pair) async {
    final errorAndStacktrace = pair as List<dynamic>;
    if (kIsWeb) {
      Log.e(errorAndStacktrace);
      return;
    }
    await FirebaseCrashlytics.instance.recordError(
      errorAndStacktrace.first,
      errorAndStacktrace.last as StackTrace?,
      fatal: true,
    );
  }).sendPort);
}

bindCrashUserIdentifier(String? userId) {
  if (kIsWeb) {
    return;
  }
  if (userId != null) {
    FirebaseCrashlytics.instance.setUserIdentifier(userId);
  } else {
    FirebaseCrashlytics.instance.setUserIdentifier("");
  }
}

bindCrashUserNickName(String? nickName) {
  if (kIsWeb) {
    return;
  }
  if (nickName != null) {
    FirebaseCrashlytics.instance.setCustomKey('NICK_NAME', nickName);
  } else {
    FirebaseCrashlytics.instance.setCustomKey('NICK_NAME', "");
  }
}

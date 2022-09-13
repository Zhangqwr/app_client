import 'dart:isolate';

import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/cupertino.dart';

///
/// 奔溃统计不支持web
/// https://firebase.google.com/docs/flutter/setup?platform=web
///

onZoneError(dynamic exception, StackTrace? stack) {
  FirebaseCrashlytics.instance.recordError(
    exception,
    stack,
    fatal: true,
  );
}

listenFlutterError() {
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
}

listenIsolateError() {
  Isolate.current.addErrorListener(RawReceivePort((pair) async {
    final errorAndStacktrace = pair as List<dynamic>;
    await FirebaseCrashlytics.instance.recordError(
      errorAndStacktrace.first,
      errorAndStacktrace.last as StackTrace?,
      fatal: true,
    );
  }).sendPort);
}

bindCrashUserIdentifier(String? userId) {
  if (userId != null) {
    FirebaseCrashlytics.instance.setUserIdentifier(userId);
  } else {
    FirebaseCrashlytics.instance.setUserIdentifier("");
  }
}

bindCrashUserNickName(String? nickName) {
  if (nickName != null) {
    FirebaseCrashlytics.instance.setCustomKey('NICK_NAME', nickName);
  } else {
    FirebaseCrashlytics.instance.setCustomKey('NICK_NAME', "");
  }
}

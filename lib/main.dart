import 'dart:async';
import 'dart:io';

import 'package:cs2go_app/api/cookie_jar.dart';
import 'package:cs2go_app/firebase/setup.dart';
import 'package:cs2go_app/pages/app_main/my_app.dart';
import 'package:cs2go_app/provider/current_locale.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/http_proxy.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rangers_applog_flutter_plugin/rangers_applog_flutter_plugin.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:sp_util/sp_util.dart';
import 'package:system_proxy/system_proxy.dart';

void main() async {
  final start = DateTime.now();
  await _beforeRunApp();
  // await SentryFlutter.init(
  //   (options) {
  //     options.dsn =
  //         'https://1aec7df440814e82af275b2811c81489@o1282825.ingest.sentry.io/6491997';
  //     // Set tracesSampleRate to 1.0 to capture 100% of transactions for performance monitoring.
  //     // We recommend adjusting this value in production.
  //     options.tracesSampleRate = 1.0;
  //   },
  //   appRunner: () => runApp(const MyApp()),
  // );
  await SystemChrome.setPreferredOrientations(
    [
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ],
  );
  runApp(const MyApp());
  final end = DateTime.now();
  Log.d(
      '⚠️⚠️本次启动前任务耗时：${end.millisecondsSinceEpoch - start.millisecondsSinceEpoch}毫秒⚠️⚠️');
  _afterRunApp();
}

/// 启动app之前的必要初始化工作。注意：
/// 1. 不要使用Api接口
Future<void> _beforeRunApp() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    // 初始化SDK
    String appId = '340133'; // appId
    String channel = 'local_test'; // 填写App下载/分发渠道，例如iOS一般是'App Store'
    bool enableEncrypt = true; // 加密开关
    bool enableDebugLog = false; // 原生端日志开关
    bool enableAB = false; // AB测试
    String? host = null; // SaaS版本使用默认的数据上送地址

    RangersApplogFlutterPlugin.initRangersAppLog(
        appId, channel, enableAB, enableEncrypt, enableDebugLog, host);
  } on Exception {
    Log.d("rangers app log init error");
  }

  /// 需要io相关的
  // 1. cookie
  await MyCookie.initialize();
  // 2. 多语言
  await currentLocale.initDefaultSetting();

  /// 不需要io的
  // 1. 屏幕适配
  await SpUtil.getInstance();
  // 2. 系统代理(正式环境也开启)
  Map<String, String>? proxy = await SystemProxy.getProxySettings();
  if (proxy != null && proxy['host'] != null && proxy['port'] != null) {
    HttpOverrides.global = HTTPProxy(proxy['host']!, proxy['port']!);
  }

  // 3.android 的状态栏
  if (Platform.isAndroid) {
    SystemUiOverlayStyle style = const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark);
    SystemChrome.setSystemUIOverlayStyle(style);
  }

  await setupFirebase();
}

_afterRunApp() async {}

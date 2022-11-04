import 'dart:async';
import 'dart:html' as html;
import 'dart:io';

import 'package:cs2go_app/api/cookie_jar.dart';
import 'package:cs2go_app/deeplink/deeplink_stream.dart';
import 'package:cs2go_app/firebase/crash.dart';
import 'package:cs2go_app/firebase/setup.dart';
import 'package:cs2go_app/pages/app_main/my_app.dart';
import 'package:cs2go_app/provider/current_locale.dart';
import 'package:cs2go_app/provider/global.p.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/http_proxy.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/utils/url_query/query.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_web_plugins/flutter_web_plugins.dart';
import 'package:rangers_applog_flutter_plugin/rangers_applog_flutter_plugin.dart';
import 'package:sp_util/sp_util.dart';
import 'package:system_proxy/system_proxy.dart';
import 'package:uni_links/uni_links.dart';

void main() async {
  runZonedGuarded<Future<void>>(() async {
    await _beforeRunApp();
    runApp(const MyApp());
    _afterRunApp();
  }, onZoneError);
}

/// 启动app之前的必要初始化工作。注意：
/// 1. 不要使用Api接口
Future<void> _beforeRunApp() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (!kIsWeb) {
    await _setupOrientation();
    await _setupNetworkProxy();
    await _setupRangersAppLog();
  }
  await initFirebase();
  listenFlutterError();
  if (kIsWeb) {
    setUrlStrategy(PathUrlStrategy());
  }
  await MyCookie.initialize();
  await currentLocale.initDefaultSetting();
  await GlobalStore.initialize();
  await SpUtil.getInstance();
  await _setupOverlayStyle();
  _setupCheckerPresets();
}

_afterRunApp() async {
  _resolveInitialDeepLink();
  _resolveURLQuery();
}

_setupOrientation() async {
  await SystemChrome.setPreferredOrientations(
    [
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ],
  );
}

_setupNetworkProxy() async {
  Map<String, String>? proxy = await SystemProxy.getProxySettings();
  if (proxy != null && proxy['host'] != null && proxy['port'] != null) {
    HttpOverrides.global = HTTPProxy(proxy['host']!, proxy['port']!);
  }
}

_setupRangersAppLog() {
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
  } catch (e) {
    Log.d("rangers app log init error");
  }
}

_setupOverlayStyle() {
  if (kIsWeb) {
    return;
  }
  if (Platform.isAndroid) {
    SystemUiOverlayStyle style = const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark);
    SystemChrome.setSystemUIOverlayStyle(style);
  }
}

_resolveInitialDeepLink() async {
  final link = await getInitialLink();
  // 防止启动过快，相关功能还未正常初始化，造成push失败
  await Future.delayed(const Duration(milliseconds: 500));
  if (link != null) {
    deepLinkSubject.add(link);
  }
}

_setupCheckerPresets() {
  RequirementChecker.resetPresets([
    RequirementItem.serverMessage,
  ]);
}

/// 处理初始化的传入参数
_resolveURLQuery() {
  URLQueryWorker.saveFromURL(html.window.location.href);
}

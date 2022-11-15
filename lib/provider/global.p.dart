import 'package:cs2go_app/provider/guide_function_tools.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:package_info/package_info.dart';

class GlobalStore extends ChangeNotifier {
  // 应用程序元数据
  PackageInfo? packageInfo;

  GuideFunctionTools? guideFunctionTools;

  ///
  String? pushToken;
  bool _grayTheme = false;

  /// 是否显示灰度模式主题，true为灰度, false显示原有主题颜色
  bool setGrayTheme([bool flag = false]) {
    _grayTheme = flag;
    notifyListeners();
    return _grayTheme;
  }

  /// 是否是灰度模式(一般特殊纪念日使用)
  bool get getGrayTheme => _grayTheme;

  // 初始化一些固定信息
  static Future<void> initialize() async {
    defaultGlobalStore.guideFunctionTools = GuideFunctionTools();
    if (defaultGlobalStore.packageInfo == null) {
      try {
        PackageInfo packageInfo = await PackageInfo.fromPlatform();
        defaultGlobalStore.packageInfo = packageInfo;
      } catch (_) {}
    }
    if (defaultGlobalStore.pushToken == null) {
      refreshPushTokenIfNeeds();
    }
  }

  /// 刷新推送token
  static Future<bool> refreshPushTokenIfNeeds() async {
    if (defaultGlobalStore.pushToken != null) {
      return true;
    }
    try {
      final token = await FirebaseMessaging.instance.getToken();
      defaultGlobalStore.pushToken = token;
      return true;
    } catch (_) {
      return false;
    }
  }
}

late final GlobalStore defaultGlobalStore = GlobalStore();

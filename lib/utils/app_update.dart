import 'dart:io';

import 'package:url_launcher/url_launcher_string.dart';

/// 应用版本更新方法
void appUpdate() {
  // 默认苹果商店链接
  String url = 'https://apps.apple.com/app/id1619734704';
  // 安卓采用谷歌商店链接
  if (Platform.isAndroid) {
    url = 'https://play.google.com/store/apps/details?id=com.cs2go.thai';
  }
  LaunchMode model = LaunchMode.externalApplication;
  launchUrlString(url, mode: model);
}

import 'package:url_launcher/url_launcher_string.dart';

/// 分享到 facebook 的工具类
class FacebookShare {
  static justOpen() {
    launchUrlString(
      "https://www.facebook.com",
      mode: LaunchMode.externalApplication,
    );
  }
}

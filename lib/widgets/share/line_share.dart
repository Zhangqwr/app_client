import 'package:url_launcher/url_launcher_string.dart';

/// 分享到line 的工具类
/// 参考 https://developers.line.biz/en/docs/line-login/using-line-url-scheme/
class LineShare {
  static justOpen() {
    launchUrlString(
      "https://line.me/R/",
      mode: LaunchMode.externalApplication,
    );
  }

  static text(String text) {
    launchUrlString(
      "https://line.me/R/share?text=${Uri.encodeQueryComponent(text)}",
      mode: LaunchMode.externalApplication,
    );
  }

  /// 只有当处于和某人聊天界面才能生效
  static pickImage() {
    launchUrlString(
      "https://line.me/R/nv/cameraRoll/single",
      mode: LaunchMode.externalApplication,
    );
  }
}

import 'package:cs2go_app/pages/browser/listeners/browser_listener.dart';
import 'package:flutter/cupertino.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// 上传steam网站cookies
class SteamCookiesUploader extends BrowserListener {
  /// 页面加载完成
  @override
  void onWebViewFinishLoad(
      WebViewController controller, String url, BuildContext context) async {
    super.onWebViewFinishLoad(controller, url, context);
  }
}

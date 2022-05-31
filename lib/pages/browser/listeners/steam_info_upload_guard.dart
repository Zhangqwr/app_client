import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:webview_flutter/webview_flutter.dart';

typedef SteamInfoUploadGuardReject = Function();

/// 在获取steam信息过程中可能会被重定向到登陆，这里进行如下操作：
/// 1. 若widgetVisible为false，则整个过程应该立即失败。
/// 2. 若widgetVisible为true，继续让用户登录
class SteamInfoUploadGuard extends BrowserListener {
  final bool widgetVisible;

  final SteamInfoUploadGuardReject? onReject;
  SteamInfoUploadGuard({
    this.widgetVisible = true,
    this.onReject,
  });

  /// 页面加载完成
  @override
  void onWebViewFinishLoad(
      WebViewController controller, String url, BuildContext context) {
    /// https://steamcommunity.com/login/home/?goto=%2Fdev%2Fapikey}
    if (widgetVisible == false &&
        url.contains('https://steamcommunity.com/login/home/')) {
      onReject?.call();
      return;
    }
    nextListener?.onWebViewFinishLoad(controller, url, context);
  }
}

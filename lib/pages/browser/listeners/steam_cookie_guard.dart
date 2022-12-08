import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// 在需要steam登陆页面中，拦截未登录状态
/// 检查到未登录后，会阻止后续BrowserListener的调用
class SteamCookieGuard extends BrowserListener {
  final VoidCallback onGuard;
  bool _callback = false;

  SteamCookieGuard({required this.onGuard});
  //  https://steamcommunity.com/login/home/?goto=%2Ftradeoffer%2F5562973466%2F
  bool _checkURL(String url) {
    if (!_callback &&
        url.contains("https://steamcommunity.com/login") &&
        url.contains("goto")) {
      _callback = true;
      onGuard();
      return true;
    }
    return false;
  }

  /// 开始加载页面
  void onWebViewStartLoad(
      WebViewController controller, String url, State<BrowserWidget> state) {
    if (!state.mounted) {
      return;
    }
    if (_checkURL(url)) {
      return;
    }
    super.onWebViewStartLoad(controller, url, state);
  }

  void onWebViewProgressChanged(WebViewController controller, int progress,
      State<BrowserWidget> state) async {
    if (!state.mounted) {
      return;
    }
    final url = await controller.currentUrl();
    if (url != null && _checkURL(url)) {
      return;
    }
    super.onWebViewProgressChanged(controller, progress, state);
  }

  /// 页面加载完成
  void onWebViewFinishLoad(
      WebViewController controller, String url, State<BrowserWidget> state) {
    if (!state.mounted) {
      return;
    }
    if (_checkURL(url)) {
      return;
    }
    super.onWebViewFinishLoad(controller, url, state);
  }
}

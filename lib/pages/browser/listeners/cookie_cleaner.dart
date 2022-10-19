import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/material.dart';
import 'package:webview_cookie_manager/webview_cookie_manager.dart';
import 'package:webview_flutter/webview_flutter.dart';

class CookieCleaner extends BrowserListener {
  /// webview 创建了
  void onWebViewCreated(
      WebViewController controller, State<BrowserWidget> state) async {
    final cookieManager = WebviewCookieManager();
    await cookieManager.clearCookies();
    super.onWebViewCreated(controller, state);
  }
}

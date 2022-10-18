import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/material.dart';
import 'package:webview_cookie_manager/webview_cookie_manager.dart';
import 'package:webview_flutter/webview_flutter.dart';

class CookieCleaner extends BrowserListener {
  final List<String> urls;

  CookieCleaner(this.urls);

  /// webview 创建了
  void onWebViewCreated(
      WebViewController controller, BuildContext context) async {
    final cookieManager = WebviewCookieManager();
    this.urls.forEach((element) async {
      await cookieManager.removeCookie(element);
    });
    super.onWebViewCreated(controller, context);
  }
}

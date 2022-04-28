import 'package:cs2go_app/pages/browser/listeners/browser_listener.dart';
import 'package:flutter/cupertino.dart';
import 'package:webview_flutter/webview_flutter.dart';

class CompositingListener extends BrowserListener {
  final List<BrowserListener> listeners;

  CompositingListener(this.listeners);

  /// webview 创建了
  @override
  void onWebViewCreated(WebViewController controller, BuildContext context) {
    super.onWebViewCreated(controller, context);
    for (final element in listeners) {
      element.onWebViewCreated(controller, context);
    }
  }

  /// 开始加载页面
  @override
  void onWebViewStartLoad(
      WebViewController controller, String url, BuildContext context) {
    super.onWebViewStartLoad(controller, url, context);
    for (final element in listeners) {
      element.onWebViewStartLoad(controller, url, context);
    }
  }

  /// 更新加载进度
  @override
  void onWebViewProgressChanged(
      WebViewController controller, int progress, BuildContext context) {
    super.onWebViewProgressChanged(controller, progress, context);
    for (final element in listeners) {
      element.onWebViewProgressChanged(controller, progress, context);
    }
  }

  /// 页面加载完成
  @override
  void onWebViewFinishLoad(
      WebViewController controller, String url, BuildContext context) {
    super.onWebViewFinishLoad(controller, url, context);
    for (final element in listeners) {
      element.onWebViewFinishLoad(controller, url, context);
    }
  }

  @override
  void onWebViewError(WebViewController controller, WebResourceError error,
      BuildContext context) {
    super.onWebViewError(controller, error, context);
    for (final element in listeners) {
      element.onWebViewError(controller, error, context);
    }
  }
}

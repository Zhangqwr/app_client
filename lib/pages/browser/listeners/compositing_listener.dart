import 'package:cs2go_app/pages/browser/listeners/browser_listener.dart';
import 'package:webview_flutter/webview_flutter.dart';

class CompositingListener extends BrowserListener {
  final List<BrowserListener> listeners;

  CompositingListener(this.listeners);

  /// webview 创建了
  @override
  void onWebViewCreated(WebViewController controller) {
    super.onWebViewCreated(controller);
    for (final element in listeners) {
      element.onWebViewCreated(controller);
    }
  }

  /// 开始加载页面
  @override
  void onWebViewStartLoad(WebViewController controller, String url) {
    super.onWebViewStartLoad(controller, url);
    for (final element in listeners) {
      element.onWebViewStartLoad(controller, url);
    }
  }

  /// 更新加载进度
  @override
  void onWebViewProgressChanged(WebViewController controller, int progress) {
    super.onWebViewProgressChanged(controller, progress);
    for (final element in listeners) {
      element.onWebViewProgressChanged(controller, progress);
    }
  }

  /// 页面加载完成
  @override
  void onWebViewFinishLoad(WebViewController controller, String url) {
    super.onWebViewFinishLoad(controller, url);
    for (final element in listeners) {
      element.onWebViewFinishLoad(controller, url);
    }
  }

  @override
  void onWebViewError(WebViewController controller, WebResourceError error) {
    super.onWebViewError(controller, error);
    for (final element in listeners) {
      element.onWebViewError(controller, error);
    }
  }
}

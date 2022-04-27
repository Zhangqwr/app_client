import 'dart:async';

import 'package:webview_flutter/webview_flutter.dart';

class BrowserListener {
  BrowserListener? nextListener;

  /// webview 创建了
  void onWebViewCreated(WebViewController controller) {
    nextListener?.onWebViewCreated(controller);
  }

  /// 决定是否加载一个请求
  FutureOr<NavigationDecision> webViewShouldLoadRequest(
      WebViewController controller, NavigationRequest request) {
    return NavigationDecision.navigate;
  }

  /// 开始加载页面
  void onWebViewStartLoad(WebViewController controller, String url) {
    nextListener?.onWebViewStartLoad(controller, url);
  }

  /// 更新加载进度
  void onWebViewProgressChanged(WebViewController controller, int progress) {
    nextListener?.onWebViewProgressChanged(controller, progress);
  }

  /// 页面加载完成
  void onWebViewFinishLoad(WebViewController controller, String url) {
    nextListener?.onWebViewFinishLoad(controller, url);
  }
}

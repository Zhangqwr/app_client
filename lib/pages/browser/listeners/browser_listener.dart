import 'package:webview_flutter/webview_flutter.dart';

class BrowserListener {
  BrowserListener? nextListener;

  /// webview 创建了
  void onWebViewCreated(WebViewController controller) {
    nextListener?.onWebViewCreated(controller);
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

  /// 加载出错
  void onWebViewError(WebViewController controller, WebResourceError error) {
    nextListener?.onWebViewError(controller, error);
  }
}

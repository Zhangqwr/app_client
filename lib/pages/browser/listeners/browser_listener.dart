import 'package:flutter/cupertino.dart';
import 'package:webview_flutter/webview_flutter.dart';

class BrowserListener {
  BrowserListener? nextListener;

  /// webview 创建了
  void onWebViewCreated(WebViewController controller, BuildContext context) {
    nextListener?.onWebViewCreated(controller, context);
  }

  /// 开始加载页面
  void onWebViewStartLoad(
      WebViewController controller, String url, BuildContext context) {
    nextListener?.onWebViewStartLoad(controller, url, context);
  }

  /// 更新加载进度
  void onWebViewProgressChanged(
      WebViewController controller, int progress, BuildContext context) {
    nextListener?.onWebViewProgressChanged(controller, progress, context);
  }

  /// 页面加载完成
  void onWebViewFinishLoad(
      WebViewController controller, String url, BuildContext context) {
    nextListener?.onWebViewFinishLoad(controller, url, context);
  }

  /// 加载出错
  void onWebViewError(WebViewController controller, WebResourceError error,
      BuildContext context) {
    nextListener?.onWebViewError(controller, error, context);
  }

  BrowserListener();

  factory BrowserListener.chain(List<BrowserListener> listeners) {
    assert(listeners.isNotEmpty);
    BrowserListener? pre;
    for (final item in listeners) {
      if (pre == null) {
        pre = item;
      } else {
        pre.nextListener = item;
        pre = item;
      }
    }
    return listeners.first;
  }
}

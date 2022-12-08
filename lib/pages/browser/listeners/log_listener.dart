import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// 获取文档标题。依赖webview的加载回调。
class LogListener extends BrowserListener {
  /// webview 创建了
  void onWebViewCreated(
      WebViewController controller, State<BrowserWidget> state) {
    if (!state.mounted) {
      return;
    }
    super.onWebViewCreated(controller, state);
    Log.d("onWebViewCreated");
  }

  /// 开始加载页面
  void onWebViewStartLoad(
      WebViewController controller, String url, State<BrowserWidget> state) {
    if (!state.mounted) {
      return;
    }
    super.onWebViewStartLoad(controller, url, state);
    Log.d("onWebViewStartLoad $url");
  }

  /// 更新加载进度
  void onWebViewProgressChanged(
      WebViewController controller, int progress, State<BrowserWidget> state) {
    if (!state.mounted) {
      return;
    }
    super.onWebViewProgressChanged(controller, progress, state);
    Log.d("onWebViewProgressChanged $progress");
  }

  /// 页面加载完成
  void onWebViewFinishLoad(
      WebViewController controller, String url, State<BrowserWidget> state) {
    if (!state.mounted) {
      return;
    }
    super.onWebViewFinishLoad(controller, url, state);
    Log.d("onWebViewFinishLoad $url");
  }

  /// 加载出错
  void onWebViewError(WebViewController controller, WebResourceError error,
      State<BrowserWidget> state) {
    if (!state.mounted) {
      return;
    }
    super.onWebViewError(controller, error, state);
    Log.d("onWebViewError $error");
  }
}

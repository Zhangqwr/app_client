import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:webview_flutter/webview_flutter.dart';

typedef BrowserCreatedCallback = Function(
    WebViewController controller, State<BrowserWidget> state);
typedef BrowserStartLoadCallback = Function(
    WebViewController controller, String url, State<BrowserWidget> state);
typedef BrowserProgressCallback = Function(
    WebViewController controller, int progress, State<BrowserWidget> state);
typedef BrowserFinishedCallback = Function(
    WebViewController controller, String url, State<BrowserWidget> state);
typedef BrowserErrorCallback = Function(WebViewController controller,
    WebResourceError error, State<BrowserWidget> state);

class BrowserClosureListener extends BrowserListener {
  final BrowserCreatedCallback? onCreated;
  final BrowserStartLoadCallback? onStartLoad;
  final BrowserProgressCallback? onProgress;
  final BrowserFinishedCallback? onFinished;
  final BrowserErrorCallback? onError;

  BrowserClosureListener({
    this.onCreated,
    this.onStartLoad,
    this.onProgress,
    this.onFinished,
    this.onError,
  });

  /// webview 创建了
  @override
  void onWebViewCreated(
      WebViewController controller, State<BrowserWidget> state) async {
    if (onCreated != null) {
      await onCreated!(controller, state);
    }
    super.onWebViewCreated(controller, state);
  }

  /// 开始加载页面
  @override
  void onWebViewStartLoad(WebViewController controller, String url,
      State<BrowserWidget> state) async {
    if (onStartLoad != null) {
      await onStartLoad!(controller, url, state);
    }
    super.onWebViewStartLoad(controller, url, state);
  }

  /// 更新加载进度
  @override
  void onWebViewProgressChanged(WebViewController controller, int progress,
      State<BrowserWidget> state) async {
    if (onProgress != null) {
      await onProgress!(controller, progress, state);
    }
    super.onWebViewProgressChanged(controller, progress, state);
  }

  /// 页面加载完成
  @override
  void onWebViewFinishLoad(WebViewController controller, String url,
      State<BrowserWidget> state) async {
    if (onFinished != null) {
      await onFinished!(controller, url, state);
    }
    super.onWebViewFinishLoad(controller, url, state);
  }

  /// 加载出错
  @override
  void onWebViewError(WebViewController controller, WebResourceError error,
      State<BrowserWidget> state) async {
    if (onError != null) {
      await onError!(controller, error, state);
    }
    super.onWebViewError(controller, error, state);
  }
}

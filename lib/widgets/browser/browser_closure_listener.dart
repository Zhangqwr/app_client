import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:webview_flutter/webview_flutter.dart';

typedef BrowserCreatedCallback = Function(
    WebViewController controller, BuildContext context);
typedef BrowserStartLoadCallback = Function(
    WebViewController controller, String url, BuildContext context);
typedef BrowserProgressCallback = Function(
    WebViewController controller, int progress, BuildContext context);
typedef BrowserFinishedCallback = Function(
    WebViewController controller, String url, BuildContext context);
typedef BrowserErrorCallback = Function(
    WebViewController controller, WebResourceError error, BuildContext context);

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
      WebViewController controller, BuildContext context) async {
    if (onCreated != null) {
      await onCreated!(controller, context);
    }
    super.onWebViewCreated(controller, context);
  }

  /// 开始加载页面
  @override
  void onWebViewStartLoad(
      WebViewController controller, String url, BuildContext context) async {
    if (onStartLoad != null) {
      await onStartLoad!(controller, url, context);
    }
    super.onWebViewStartLoad(controller, url, context);
  }

  /// 更新加载进度
  @override
  void onWebViewProgressChanged(
      WebViewController controller, int progress, BuildContext context) async {
    if (onProgress != null) {
      await onProgress!(controller, progress, context);
    }
    super.onWebViewProgressChanged(controller, progress, context);
  }

  /// 页面加载完成
  @override
  void onWebViewFinishLoad(
      WebViewController controller, String url, BuildContext context) async {
    if (onFinished != null) {
      await onFinished!(controller, url, context);
    }
    super.onWebViewFinishLoad(controller, url, context);
  }

  /// 加载出错
  @override
  void onWebViewError(WebViewController controller, WebResourceError error,
      BuildContext context) async {
    if (onError != null) {
      await onError!(controller, error, context);
    }
    super.onWebViewError(controller, error, context);
  }
}

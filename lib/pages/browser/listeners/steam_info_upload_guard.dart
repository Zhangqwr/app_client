import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:webview_flutter/webview_flutter.dart';

typedef SteamInfoUploadGuarder = bool Function(String url);
typedef SteamInfoUploadGuardReject = Function();

/// 在获取steam信息过程中可能会被重定向到其他页面，如登陆。这里进行拦截
class SteamInfoUploadGuard extends BrowserListener {
  final SteamInfoUploadGuarder shouldReject;
  final SteamInfoUploadGuardReject? onReject;
  SteamInfoUploadGuard({
    required this.shouldReject,
    this.onReject,
  });

  /// 页面加载完成
  @override
  void onWebViewFinishLoad(
      WebViewController controller, String url, State<BrowserWidget> state) {
    if (shouldReject(url)) {
      onReject?.call();
    }
    super.onWebViewFinishLoad(controller, url, state);
  }
}

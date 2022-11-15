import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// 获取文档标题。依赖webview的加载回调。
class LogListener extends BrowserListener {
  /// 开始加载页面
  void onWebViewStartLoad(
      WebViewController controller, String url, State<BrowserWidget> state) {
    super.onWebViewStartLoad(controller, url, state);
    Log.d("start load url: $url");
  }
}

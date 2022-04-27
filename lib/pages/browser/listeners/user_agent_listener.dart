import 'package:cs2go_app/pages/browser/listeners/browser_listener.dart';
import 'package:webview_flutter/webview_flutter.dart';

class UserAgentListener extends BrowserListener {
  /// 需要改变的代理字符串
  final String? userAgent;

  /// 使用追加模式。在当前webview的代理后面追加。默认true
  final bool append;

  UserAgentListener({this.userAgent, this.append = true});

  /// webview 创建了
  @override
  void onWebViewCreated(WebViewController controller) {
    super.onWebViewCreated(controller);
    // TODO: 修改
  }
}

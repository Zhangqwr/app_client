import 'package:cs2go_app/pages/browser/listeners/browser_listener.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:package_info/package_info.dart';
import 'package:webview_flutter/webview_flutter.dart';

class UserAgentListener extends BrowserListener {
  /// 需要改变的代理字符串。默认是 cs2go/version
  final String? userAgent;

  /// 使用追加模式。在当前webview的代理后面追加。默认true
  final bool append;

  UserAgentListener({this.userAgent, this.append = true});

  /// 模拟UserAgent
  UserAgentListener.mock({required this.userAgent}) : append = false;

  /// webview 创建了
  @override
  void onWebViewCreated(WebViewController controller) async {
    super.onWebViewCreated(controller);
  }

  @override
  void onWebViewStartLoad(WebViewController controller, String url) async {
    super.onWebViewStartLoad(controller, url);

    /// 获取ua，若没有指定则使用默认的策略生成
    String? ua = userAgent;
    if (ua == null) {
      PackageInfo packageInfo = await PackageInfo.fromPlatform();
      ua = 'cs2go/${packageInfo.version}';
    }

    final js = """
    (function () {
      const ua = navigator.userAgent;
      let nua = ${append ? "ua + ' ' + '$ua'" : "'$ua'"};
      Object.defineProperty(navigator, "userAgent", { value: nua, writable: false });
    })();
    """;
    final ret = await controller.runJavascriptReturningResult(js);
    Log.d('$js run with result: $ret');
  }
}

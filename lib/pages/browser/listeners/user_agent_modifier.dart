import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:package_info/package_info.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// 改变浏览器的用户代理字符串
class UserAgentModifier extends BrowserListener {
  /// 需要改变的代理字符串。默认是 cs2go/version
  final String? userAgent;

  /// 使用追加模式。在当前webview的代理后面追加。默认true
  final bool append;

  UserAgentModifier({this.userAgent, this.append = true});

  /// 模拟UserAgent
  UserAgentModifier.mock({required this.userAgent}) : append = false;

  /// webview 创建了
  @override
  void onWebViewCreated(
      WebViewController controller, State<BrowserWidget> state) async {
    await _modifyUserAgentByController(controller);
    super.onWebViewCreated(controller, state);
  }

  @override
  void onWebViewStartLoad(WebViewController controller, String url,
      State<BrowserWidget> state) async {
    await _modifyUserAgentByController(controller);
    super.onWebViewStartLoad(controller, url, state);
  }

  _modifyUserAgentByController(WebViewController controller) async {
    Log.d('UserAgentModifier in progress');

    /// 获取ua，若没有指定则使用默认的策略生成
    String? ua = userAgent;
    if (ua == null) {
      PackageInfo packageInfo = await PackageInfo.fromPlatform();
      ua = 'cs2go/${packageInfo.version}';
    }

    final js = """
    (function () {
      const ua = navigator.userAgent;
      if (ua.indexOf('cs2go') !== -1) {
        return;
      }
      let nua = ${append ? "ua + ' ' + '$ua'" : "'$ua'"};
      Object.defineProperty(navigator, "userAgent", { value: nua, writable: false });
    })();
    """;
    try {
      await controller.runJavascript(js);
    } catch (e) {
      Log.d("modify userAgent failed with error: $e");
    }
  }
}

import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/material.dart';
import 'package:webview_cookie_manager/webview_cookie_manager.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// 更新steam相关信息时，检查登陆的steam是否为需要的steam id

typedef SteamExpectIdCheckerFailCallback = Function();

class SteamExpectIdChecker extends BrowserListener {
  final SteamExpectIdCheckerFailCallback onFail;

  /// 出错时是否继续下一个listener
  final bool continueAfterFail;

  SteamExpectIdChecker({
    required this.onFail,
    this.continueAfterFail = false,
  });

  Future<bool> _checkIfFail() async {
    final cookies =
        await WebviewCookieManager().getCookies('https://steamcommunity.com');
    if (cookies.isEmpty) {
      return false;
    }
    final steamId = defaultUserModel.user?.steamId;
    final steamMachineAuth =
        cookies.where((e) => e.name.startsWith('steamMachineAuth'));
    if (steamMachineAuth.isNotEmpty &&
        steamMachineAuth.first.name != "steamMachineAuth$steamId") {
      return true;
    }

    final steamLoginSecureCookies =
        cookies.where((e) => e.name.startsWith('steamLoginSecure'));
    if (steamLoginSecureCookies.isNotEmpty &&
        steamLoginSecureCookies.first.value.split("%7C")[0] != steamId) {
      return true;
    }

    return false;
  }

  /// 页面加载完成
  @override
  void onWebViewFinishLoad(
      WebViewController controller, String url, BuildContext context) async {
    final fail = await _checkIfFail();
    if (fail && continueAfterFail == false) {
      return;
    }
    super.onWebViewFinishLoad(controller, url, context);
  }
}

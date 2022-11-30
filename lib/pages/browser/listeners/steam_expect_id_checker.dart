import 'package:cs2go_app/constants/steam_link.dart';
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

  Future<bool> _checkIfFail({required String url}) async {
    var currentDomain = SteamLink.steamBaseDomain;
    if (url.contains(SteamLink.steamStoreDomain)) {
      currentDomain = SteamLink.steamStoreDomain;
    }
    final cookieManager = WebviewCookieManager();
    final cookies = await cookieManager.getCookies(currentDomain);
    if (cookies.isEmpty) {
      return false;
    }
    final steamId = defaultUserModel.user?.steamId;

    /// 没有判断依据，认为没有失败
    final steamLoginSecureCookies =
        cookies.where((e) => e.name.startsWith('steamLoginSecure'));
    if (steamLoginSecureCookies.isEmpty) {
      return false;
    }
    final id = steamLoginSecureCookies.first.value.split("%7C")[0];
    if (id != steamId) {
      await cookieManager.clearCookies();
      return true;
    }

    return false;
  }

  /// 页面加载完成
  @override
  void onWebViewFinishLoad(WebViewController controller, String url,
      State<BrowserWidget> state) async {
    final fail = await _checkIfFail(url: url);
    if (fail) {
      onFail();
      if (!continueAfterFail) {
        return;
      }
    }
    super.onWebViewFinishLoad(controller, url, state);
  }
}

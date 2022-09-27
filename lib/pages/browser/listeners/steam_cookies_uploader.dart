import 'dart:io';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/steam_link.dart';
import 'package:cs2go_app/pages/browser/steam_info_page_result.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:openapi/openapi.dart';
import 'package:webview_cookie_manager/webview_cookie_manager.dart';
import 'package:webview_flutter/webview_flutter.dart';

typedef SteamCookiesUploaderCallback = Function(SteamInfoPageResult result);

/// 上传steam网站cookies
class SteamCookiesUploader extends BrowserListener {
  final SteamCookiesUploaderCallback? callback;

  SteamCookiesUploader({required this.callback});

  /// 保存SteamCookie
  Future<List<Cookie>> perform({required String url}) async {
    // steamLoginSecure=76561199049473828%7¢%7C1C343A77D832DCC21D1BD763847DBCBFC8C98115:
    var currentDomain = SteamLink.steamBaseDomain;
    // store相关的Cookie当前是上传不了的（store登录的重定向地址被拦截，没有走到这里）
    if (url.contains(SteamLink.steamStoreDomain)) {
      currentDomain = SteamLink.steamStoreDomain;
    }
    final cookies = await WebviewCookieManager().getCookies(currentDomain);
    final showUpload = cookies
        .where((element) => element.name == "steamLoginSecure")
        .isNotEmpty;
    if (showUpload == false) {
      return [];
    }

    /// 上传服务器
    final ret = cookies.map((e) => '${e.name}=${e.value}').join("; ");
    await BaseNetWork.instance.openapi.getMeApi().uploadCookies(
          cookiesRequest: CookiesRequest((c) => c
            ..data = ret
            ..host = currentDomain),
        );
    SteamUtils.setSteamCookies(cookies);
    return cookies;
  }

  _callback(SteamInfoPageResult result) {
    if (callback == null) {
      return;
    }
    callback!(result);
  }

  /// 页面加载完成
  @override
  void onWebViewFinishLoad(
      WebViewController controller, String url, BuildContext context) async {
    try {
      final cookies = await perform(url: url);

      /// 没有cookie表示用户没有登陆，此时等待用户登陆
      if (cookies.isEmpty) {
        return;
      }
      _callback(SteamInfoPageSuccessResult(info: cookies));
    } catch (error) {
      _callback(SteamInfoPageFailResult(reason: error));
    }
    super.onWebViewFinishLoad(controller, url, context);
  }

  /// 加载出错
  void onWebViewError(WebViewController controller, WebResourceError error,
      BuildContext context) {
    _callback(SteamInfoPageFailResult(reason: error));
    super.onWebViewError(controller, error, context);
  }
}

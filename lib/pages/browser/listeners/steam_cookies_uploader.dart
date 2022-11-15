import 'dart:async';
import 'dart:io';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/steam_link.dart';
import 'package:cs2go_app/models/config_store.dart';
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

  /// 回调函数是否执行过。防止steam登陆快速跳转多个地址，造成多次回调
  bool didCallback = false;

  SteamCookiesUploader({this.callback});

  /// 保存SteamCookie
  Future<List<Cookie>> perform({required String url}) async {
    /// 通过Store进行登录时(跟更新Steam Cookie相关)，不上传（后续会加载Steam的登录页面，如果上传，可能获取到原来的Steam相关的Cookie造成上传失效的Cookie）
    if (url.contains(SteamLink.steamStoreDomain) ||
        url.contains(SteamLink.steamBaseDomain)) {
      return [];
    }

    // Steam 网站 Cookie
    final cookies =
        await WebviewCookieManager().getCookies(SteamLink.steamBaseDomain);
    final showUpload = cookies
        .where((element) => element.name == "steamLoginSecure")
        .isNotEmpty;
    if (showUpload == false) {
      return [];
    }

    // Store 网站 Cookie
    bool showUploadStore = ConfigStore.instance.uploadSteamStoreCookie;
    List<Cookie> storeCookies = [];
    if (showUploadStore) {
      storeCookies =
          await WebviewCookieManager().getCookies(SteamLink.steamStoreDomain);
      showUploadStore = cookies
          .where((element) => element.name == "steamLoginSecure")
          .isNotEmpty;
    }

    /// 上传服务器
    final ret = cookies.map((e) => '${e.name}=${e.value}').join("; ");
    await BaseNetWork.instance.openapi.getMeApi().uploadCookies(
          cookiesRequest: CookiesRequest((c) => c
            ..data = ret
            ..host = SteamLink.steamBaseDomain),
        );
    if (showUploadStore) {
      final retStore =
          storeCookies.map((e) => '${e.name}=${e.value}').join("; ");
      await BaseNetWork.instance.openapi.getMeApi().uploadCookies(
            cookiesRequest: CookiesRequest((c) => c
              ..data = retStore
              ..host = SteamLink.steamStoreDomain),
          );
    }
    SteamUtils.setSteamCookies(cookies);
    return cookies;
  }

  _callback(SteamInfoPageResult result) {
    if (callback == null) {
      return;
    }

    didCallback = true;
    callback!(result);
  }

  /// 开始加载页面
  void onWebViewStartLoad(WebViewController controller, String url,
      State<BrowserWidget> state) async {
    if (!state.mounted || didCallback) {
      return;
    }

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
    super.onWebViewStartLoad(controller, url, state);
  }

  /// 页面加载完成
  @override
  void onWebViewFinishLoad(WebViewController controller, String url,
      State<BrowserWidget> state) async {
    if (!state.mounted || didCallback) {
      return;
    }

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
    super.onWebViewFinishLoad(controller, url, state);
  }

  /// 加载出错
  void onWebViewError(WebViewController controller, WebResourceError error,
      State<BrowserWidget> state) {
    if (didCallback) {
      return;
    }
    _callback(SteamInfoPageFailResult(reason: error));
    super.onWebViewError(controller, error, state);
  }
}

import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/extensions/build_context.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/browser/listeners/cookie_cleaner.dart';
import 'package:cs2go_app/pages/browser/listeners/steam_cookies_uploader.dart';
import 'package:cs2go_app/pages/browser/listeners/steam_expect_id_checker.dart';
import 'package:cs2go_app/pages/browser/listeners/steam_remember_me_robot.dart';
import 'package:cs2go_app/pages/browser/navigation_resolver/steam_cookie_update_resolver.dart';
import 'package:cs2go_app/pages/browser/steam_info_page_result.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// 让用户登录steam，更新其登陆cookie页面。pop时会携带 SteamInfoPageResult
/// 登录流程解析
/// 1、登录Store
/// 2、登录成功跳转到store.steampowered.com/account
/// 3、拦截上一步跳转链接，加载Steam登录链接，刷新Cookie
/// 4、根据拦截继续后续的Cookie上传等操作
class SteamCookieUpdatePage extends StatefulWidget {
  const SteamCookieUpdatePage({
    Key? key,
  }) : super(key: key);

  @override
  State<SteamCookieUpdatePage> createState() => _SteamCookieUpdatePageState();
}

class _SteamCookieUpdatePageState extends State<SteamCookieUpdatePage> {
  String get _urlStoreLogin =>
      "https://store.steampowered.com/login/?redir=account%2F&redir_ssl=1";

  String get _urlSteamLogin =>
      "https://login.steampowered.com/jwt/refresh?redir=https%3A%2F%2Fsteamcommunity.com%2Flogin%2Fhome%2F";

  String get _urlDefault => _urlStoreLogin;
  bool willRedirect = false;

  Completer<WebViewController> webViewController =
      Completer<WebViewController>();

  late final BrowserWidget _cachedBrowser = BrowserWidget(
    url: _urlDefault,
    listener: BrowserListener.chain([
      CookieCleaner(),
      SteamRememberMeRobot(),
      SteamExpectIdChecker(
        onFail: _onSteamIdCheckFail,
      ),
      SteamCookiesUploader(callback: _onResult),
    ]),
    navigationResolver:
        SteamCookieUpdateResolver(resolverStoreUrlSuc: _resolverStoreUrlSuc),
    webViewController: webViewController,
  );

  _onSteamIdCheckFail() async {
    if (!mounted) {
      return;
    }
    toastInfo(S.current.steamAccountNotMatch);
    final controller = await webViewController.future;
    controller.loadUrl(_urlDefault);
    // context.router.pop<SteamInfoPageResult>(
    //   SteamInfoPageFailResult(reason: StateError("STEAM NOT MATCH")),
    // );
  }

  /// 拦截Store登录回调地址成功的回调
  _resolverStoreUrlSuc() async {
    willRedirect = true;
    final controller = await webViewController.future;
    controller.loadUrl(_urlSteamLogin);
  }

  _onResult(SteamInfoPageResult result) async {
    if (!mounted) {
      return;
    }
    bool fail = !(result is SteamInfoPageSuccessResult);
    // 从Store链接跳转到Steam链接，会中断Store链接，造成错误回调
    if (fail && willRedirect) {
      willRedirect = fail;
      return;
    }
    toastInfo(fail ? S.current.fail : S.current.success);
    context.router.pop<SteamInfoPageResult>(
      result,
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        context.showLoading();
        try {
          await SteamCookiesUploader().perform(url: _urlSteamLogin);
        } catch (_) {}
        context.hideLoading();
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('STEAM'),
        ),
        body: _cachedBrowser,
      ),
    );
  }
}

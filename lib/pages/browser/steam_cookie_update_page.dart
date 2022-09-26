import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/browser/listeners/steam_cookies_uploader.dart';
import 'package:cs2go_app/pages/browser/listeners/steam_expect_id_checker.dart';
import 'package:cs2go_app/pages/browser/listeners/steam_remember_me_robot.dart';
import 'package:cs2go_app/pages/browser/steam_info_page_result.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// 让用户登录steam，更新其登陆cookie页面。pop时会携带 SteamInfoPageResult
class SteamCookieUpdatePage extends StatefulWidget {
  const SteamCookieUpdatePage({
    Key? key,
  }) : super(key: key);

  @override
  State<SteamCookieUpdatePage> createState() => _SteamCookieUpdatePageState();
}

class _SteamCookieUpdatePageState extends State<SteamCookieUpdatePage> {
  String get _url =>
      "https://store.steampowered.com/login/?redir=account%2F&redir_ssl=1";

  Completer<WebViewController> webViewController =
      Completer<WebViewController>();

  late final Widget _cachedBrowser = BrowserWidget(
    url: _url,
    listener: BrowserListener.chain([
      SteamRememberMeRobot(),
      SteamExpectIdChecker(
        onFail: _onSteamIdCheckFail,
      ),
      SteamCookiesUploader(callback: _onResult),
    ]),
    webViewController: webViewController,
  );

  _onSteamIdCheckFail() async {
    if (!mounted) {
      return;
    }
    toastInfo(S.current.steamAccountNotMatch);
    final controller = await webViewController.future;
    controller.loadUrl(_url);
    // context.router.pop<SteamInfoPageResult>(
    //   SteamInfoPageFailResult(reason: StateError("STEAM NOT MATCH")),
    // );
  }

  _onResult(SteamInfoPageResult result) async {
    if (!mounted) {
      return;
    }
    toastInfo(result is SteamInfoPageSuccessResult
        ? S.current.success
        : S.current.fail);
    context.router.pop<SteamInfoPageResult>(
      result,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('STEAM'),
      ),
      body: _cachedBrowser,
    );
  }
}

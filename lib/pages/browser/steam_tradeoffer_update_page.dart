import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/dialogs/steam_set_key_fail_dialog.dart';
import 'package:cs2go_app/dialogs/steam_set_key_success_dialog.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/browser/listeners/steam_cookies_uploader.dart';
import 'package:cs2go_app/pages/browser/listeners/steam_expect_id_checker.dart';
import 'package:cs2go_app/pages/browser/listeners/steam_info_upload_guard.dart';
import 'package:cs2go_app/pages/browser/listeners/steam_remember_me_robot.dart';
import 'package:cs2go_app/pages/browser/listeners/steam_tradeoffer_url_uploader.dart';
import 'package:cs2go_app/pages/browser/steam_info_page_result.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/material.dart';

/// steam 交易链接更新页面。
/// 该页面会自动pop并携带 SteamInfoPageResult 类型数据
class SteamTradeOfferUpdatePage extends StatefulWidget {
  const SteamTradeOfferUpdatePage({
    Key? key,
    this.steamId,
    this.showDialogWhenResult = true,
    this.visible = true,
  }) : super(key: key);

  /// 需要获取的steam id
  final String? steamId;

  /// 有处理结果后是否弹窗提示。若[visible]为false，则失效。
  final bool showDialogWhenResult;

  /// 页面是否可见
  final bool visible;

  @override
  State<SteamTradeOfferUpdatePage> createState() =>
      _SteamTradeOfferUpdatePageState();
}

class _SteamTradeOfferUpdatePageState extends State<SteamTradeOfferUpdatePage> {
  String get _url =>
      "https://steamcommunity.com/profiles/${widget.steamId ?? defaultUserModel.user?.steamId}/tradeoffers/privacy";

  late final Widget _cachedBrowser = BrowserWidget(
    url: _url,
    listener: BrowserListener.chain([
      SteamInfoUploadGuard(
        shouldReject: (url) => widget.visible ? false : !url.contains(_url),
        onReject: _onGuardReject,
      ),
      SteamExpectIdChecker(
        onFail: _onSteamIdCheckFail,
      ),
      SteamRememberMeRobot(),
      SteamCookiesUploader(callback: _onResult),
      SteamTradeOfferURLUploader(
        widgetVisible: widget.visible,
        onResult: _onResult,
      ),
    ]),
  );

  _onGuardReject() {
    context.router.pop<SteamInfoPageResult>(
      SteamInfoPageFailResult(reason: StateError("404")),
    );
  }

  _onSteamIdCheckFail() {
    context.router.pop<SteamInfoPageResult>(
      SteamInfoPageFailResult(reason: StateError("STEAM NOT MATCH")),
    );
  }

  _onResult(SteamInfoPageResult result) async {
    if (widget.visible && widget.showDialogWhenResult) {
      if (result is SteamInfoPageFailResult) {
        await presentSteamSetKeyFailDialog(context, isTradeOffer: true);
      } else if (result is SteamInfoPageSuccessResult) {
        await presentSteamSetKeySuccessDialog(context, isTradeOffer: true);
      } else {
        throw "unhandled Result type";
      }
    }

    context.router.pop<SteamInfoPageResult>(result);
  }

  @override
  Widget build(BuildContext context) {
    final child = Scaffold(
      appBar: AppBar(
        title: const Text('STEAM'),
      ),
      body: _cachedBrowser,
    );
    if (widget.visible == true) {
      return child;
    }
    return Visibility(
      visible: false,
      maintainState: true,
      child: child,
    );
  }
}

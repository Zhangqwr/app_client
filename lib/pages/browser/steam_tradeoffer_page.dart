import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/dialogs/steam_set_key_fail_dialog.dart';
import 'package:cs2go_app/dialogs/steam_set_key_success_dialog.dart';
import 'package:cs2go_app/pages/browser/listeners/steam_cookies_uploader.dart';
import 'package:cs2go_app/pages/browser/listeners/steam_info_upload_guard.dart';
import 'package:cs2go_app/pages/browser/listeners/steam_remember_me_robot.dart';
import 'package:cs2go_app/pages/browser/listeners/steam_tradeoffer_url_uploader.dart';
import 'package:cs2go_app/pages/browser/steam_info_page_result.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/material.dart';

/// steam 交易链接更新页面。
/// 该页面会自动pop并携带 SteamInfoPageResult 类型数据
class SteamUpdateTradeOfferPage extends StatefulWidget {
  const SteamUpdateTradeOfferPage({
    Key? key,
    required this.steamId,
    this.showDialogWhenResult = true,
    this.visible = true,
  }) : super(key: key);

  /// 需要获取的steam id
  final String steamId;

  /// 有处理结果后是否弹窗提示。若[visible]为false，则失效。
  final bool showDialogWhenResult;

  /// 页面是否可见
  final bool visible;

  @override
  State<SteamUpdateTradeOfferPage> createState() =>
      _SteamUpdateTradeOfferPageState();
}

class _SteamUpdateTradeOfferPageState extends State<SteamUpdateTradeOfferPage> {
  String get _url =>
      "https://steamcommunity.com/profiles/${widget.steamId}/tradeoffers/privacy";

  late final Widget _cachedBrowser = BrowserWidget(
    url: _url,
    listener: BrowserListener.chain([
      SteamInfoUploadGuard(
          widgetVisible: widget.visible, onReject: _onGuardReject),
      SteamRememberMeRobot(),
      SteamCookiesUploader(),
      SteamTradeOfferURLUploader(_onTradeOfferUploaderResult),
    ]),
  );

  _onGuardReject() {
    context.router.pop<SteamInfoPageResult>(
      SteamInfoPageResult.needsLogin,
    );
  }

  _onTradeOfferUploaderResult(String? url) async {
    if (widget.visible && widget.showDialogWhenResult) {
      if (url == null) {
        await presentSteamSetKeyFailDialog(context);
      } else {
        await presentSteamSetKeySuccessDialog(context);
      }
    }

    context.router.pop<SteamInfoPageResult>(
      url == null ? SteamInfoPageResult.fail : SteamInfoPageResult.success,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: widget.visible,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('STEAM'),
        ),
        body: _cachedBrowser,
      ),
    );
  }
}

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/dialogs/steam_set_key_fail_dialog.dart';
import 'package:cs2go_app/dialogs/steam_set_key_success_dialog.dart';
import 'package:cs2go_app/pages/browser/listeners/steam_tradeoffer_url_uploader.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/material.dart';

/// steam 交易链接更新页面
class SteamUpdateTradeOfferPage extends StatefulWidget {
  const SteamUpdateTradeOfferPage({
    Key? key,
    required this.steamId,
    this.autoPopWhenSuccess = true,
    this.showDialogWhenSuccess = true,
    this.visible = true,
  }) : super(key: key);

  /// 需要获取的steam id
  final String steamId;

  /// 成功后是否自动退出
  final bool autoPopWhenSuccess;

  /// 成功后是否弹窗提示
  final bool showDialogWhenSuccess;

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
    listener: SteamTradeOfferURLUploader(_onTradeOfferUploaderResult),
  );

  _onTradeOfferUploaderResult(String? url) async {
    if (url == null) {
      await presentSteamSetKeyFailDialog(context);
      return;
    }
    if (widget.showDialogWhenSuccess) {
      await presentSteamSetKeySuccessDialog(context);
    }
    if (widget.autoPopWhenSuccess) {
      context.router.pop(true);
    }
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

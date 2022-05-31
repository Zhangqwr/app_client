import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/dialogs/steam_set_key_fail_dialog.dart';
import 'package:cs2go_app/dialogs/steam_set_key_success_dialog.dart';
import 'package:cs2go_app/pages/browser/listeners/steam_cookies_uploader.dart';
import 'package:cs2go_app/pages/browser/listeners/steam_info_upload_guard.dart';
import 'package:cs2go_app/pages/browser/listeners/steam_inventory_uploader.dart';
import 'package:cs2go_app/pages/browser/listeners/steam_remember_me_robot.dart';
import 'package:cs2go_app/pages/browser/steam_info_page_result.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/material.dart';

/// 更新steam交易链接
class SteamInventoryUpdatePage extends StatefulWidget {
  const SteamInventoryUpdatePage({
    Key? key,
    required this.steamId,
    this.readonly = true,
    this.showDialogWhenResult = true,
    this.visible = true,
  }) : super(key: key);

  /// 需要获取的steam id
  final String steamId;

  /// 只读模式，不会更新状态到服务器
  final bool readonly;

  /// 在获取到结构后显示dialog
  final bool showDialogWhenResult;

  /// 是否可见
  final bool visible;

  @override
  State<SteamInventoryUpdatePage> createState() =>
      _SteamInventoryUpdatePageState();
}

class _SteamInventoryUpdatePageState extends State<SteamInventoryUpdatePage> {
  late final _url =
      "https://steamcommunity.com/profiles/${widget.steamId}/edit/settings";
  late final Widget _cachedBrowser = BrowserWidget(
    url: _url,
    listener: BrowserListener.chain([
      SteamInfoUploadGuard(
          widgetVisible: widget.visible, onReject: _onGuardReject),
      SteamRememberMeRobot(),
      SteamCookiesUploader(),
      SteamInventoryUploader(),
    ]),
  );

  _onGuardReject() {
    context.router.pop<SteamInfoPageResult>(
      SteamInfoPageResult.needsLogin,
    );
  }

  _onApiKeyResult(String? url) async {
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
      maintainState: true,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('STEAM'),
        ),
        body: _cachedBrowser,
      ),
    );
  }
}

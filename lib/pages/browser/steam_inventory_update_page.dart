import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/dialogs/steam_set_inventory_fail_dialog.dart';
import 'package:cs2go_app/dialogs/steam_set_inventory_success_dialog.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/browser/listeners/steam_cookies_uploader.dart';
import 'package:cs2go_app/pages/browser/listeners/steam_expect_id_checker.dart';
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
    this.steamId,
    this.readonly = false,
    this.showDialogWhenResult = true,
    this.visible = true,
  }) : super(key: key);

  /// 需要获取的steam id
  final String? steamId;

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
      "https://steamcommunity.com/profiles/${widget.steamId ?? defaultUserModel.user?.steamId}/edit/settings";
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
      SteamInventoryUploader(
        widgetVisible: widget.visible,
        onResult: _onResult,
        readonly: widget.readonly,
      ),
    ]),
  );

  _onGuardReject() {
    /// 网页被重定向，说明无法直接获取目标信息，返回404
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
    if (!widget.visible) {
      context.router.pop<SteamInfoPageResult>(result);
      return;
    }
    if (widget.visible && widget.showDialogWhenResult) {
      if (result is SteamInfoPageFailResult) {
        await presentSteamSetInventoryFailDialog(context);
      } else if (result is SteamInfoPageSuccessResult) {
        await presentSteamSetInventorySuccessDialog(context);
      } else {
        throw "unhandled Result type";
      }
    }
    context.router.pop<SteamInfoPageResult>(result);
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

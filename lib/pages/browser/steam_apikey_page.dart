import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/dialogs/steam_set_key_fail_dialog.dart';
import 'package:cs2go_app/dialogs/steam_set_key_success_dialog.dart';
import 'package:cs2go_app/pages/browser/listeners/steam_apikey_uploader.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/material.dart';

class SteamApiKeyPage extends StatefulWidget {
  const SteamApiKeyPage({
    Key? key,
    this.autoPopWhenSuccess = true,
    this.showDialogWhenSuccess = true,
    this.visible = true,
  }) : super(key: key);

  /// 成功后是否自动退出
  final bool autoPopWhenSuccess;

  /// 成功后是否弹窗提示
  final bool showDialogWhenSuccess;

  final bool visible;

  @override
  State<SteamApiKeyPage> createState() => _SteamApiKeyPageState();
}

class _SteamApiKeyPageState extends State<SteamApiKeyPage> {
  final _url = "https://steamcommunity.com/login/home/?goto=";

  // final _url = "https://www.baidu.com";
  late final Widget _cachedBrowser = BrowserWidget(
    url: _url,
    listener: SteamApiKeyUploader(_onApiKeyResult),
  );

  _onApiKeyResult(String? url) async {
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

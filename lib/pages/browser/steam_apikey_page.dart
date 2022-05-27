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
  final _url = "https://steamcommunity.com/dev/apikey";

  late final Widget _cachedBrowser = BrowserWidget(
    url: _url,
    listener: SteamApiKeyUploader(),
  );

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: widget.visible,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('CS2GO'),
        ),
        body: _cachedBrowser,
      ),
    );
  }
}

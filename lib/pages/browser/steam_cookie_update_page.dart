import 'package:cs2go_app/pages/browser/listeners/steam_remember_me_robot.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/material.dart';

/// 让用户登录steam，更新其登陆cookie页面
class SteamCookieUpdatePage extends StatefulWidget {
  const SteamCookieUpdatePage({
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
  State<SteamCookieUpdatePage> createState() => _SteamCookieUpdatePageState();
}

class _SteamCookieUpdatePageState extends State<SteamCookieUpdatePage> {
  String get _url =>
      "https://steamcommunity.com/login/home/?from=need_steam_login";

  late final Widget _cachedBrowser = BrowserWidget(
    url: _url,
    listener: SteamRememberMeRobot(),
  );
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

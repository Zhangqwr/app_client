import 'package:cs2go_app/constants/steam_link.dart';
import 'package:cs2go_app/pages/browser/dependency_provider/app_version_provider.dart';
import 'package:cs2go_app/pages/browser/listeners/authorization_token_saver.dart';
import 'package:cs2go_app/pages/browser/listeners/steam_cookies_uploader.dart';
import 'package:cs2go_app/pages/browser/listeners/steam_login_saver.dart';
import 'package:cs2go_app/pages/browser/listeners/user_agent_modifier.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/material.dart';

/// steam登陆页。未完成，缺少获取信息后的处理
class SteamLoginBrowserPage extends StatefulWidget with AppbarBuilder {
  const SteamLoginBrowserPage({Key? key}) : super(key: key);

  @override
  State<SteamLoginBrowserPage> createState() => _SteamLoginBrowserPageState();
}

class _SteamLoginBrowserPageState extends State<SteamLoginBrowserPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: widget.buildAppbar(context, 'CS2GO'),
      body: BrowserWidget(
        url: SteamLink.login,
        listener: BrowserListener.chain([
          UserAgentModifier(),
          AuthorizationTokenSaver(),
          SteamCookiesUploader(),
          SteamLoginSaver(),
        ]),
        dependencyProvider: BrowserDependencyProvider.reverseChain([
          AppVersionProvider(),
        ]),
      ),
    );
  }
}

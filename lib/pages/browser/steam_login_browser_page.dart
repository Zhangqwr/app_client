import 'package:cs2go_app/constants/steam_link.dart';
import 'package:cs2go_app/pages/browser/listeners/authorization_token_saver.dart';
import 'package:cs2go_app/pages/browser/listeners/browser_listener.dart';
import 'package:cs2go_app/pages/browser/listeners/steam_cookies_uploader.dart';
import 'package:cs2go_app/pages/browser/listeners/steam_login_saver.dart';
import 'package:cs2go_app/pages/browser/listeners/user_agent_modifier.dart';
import 'package:cs2go_app/pages/browser/widgets/app_version_provider.dart';
import 'package:cs2go_app/pages/browser/widgets/browser_dependency_provider.dart';
import 'package:cs2go_app/pages/browser/widgets/browser_widget.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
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
        dependencyProvider: BrowserDependencyProvider.chain([
          AppVersionProvider(),
        ]),
      ),
    );
  }
}

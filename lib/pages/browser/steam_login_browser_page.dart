import 'package:cs2go_app/constants/steam_link.dart';
import 'package:cs2go_app/pages/browser/dependency_provider/steam_login_cookies_provider.dart';
import 'package:cs2go_app/pages/browser/navigation_resolver/steam_login_redirect_resolver.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/material.dart';

/// Steam授权登录app页面。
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
        dependencyProvider: BrowserDependencyProvider.reverseChain([
          SteamLoginCookiesProvider(),
        ]),
        navigationResolver: SteamLoginRedirectResolver(),
        // listener: ErrorPresenter(),
      ),
    );
  }
}

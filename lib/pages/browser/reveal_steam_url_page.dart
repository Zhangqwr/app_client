import 'package:cs2go_app/pages/browser/dependency_provider/steam_login_cookies_provider.dart';
import 'package:cs2go_app/pages/browser/listeners/steam_cookies_uploader.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/material.dart';

/// 显示steam相关页面。会提供steam的cookie
class RevealSteamURLPage extends StatefulWidget with AppbarBuilder {
  const RevealSteamURLPage({Key? key, required this.url, this.title})
      : super(key: key);

  final String url;

  final String? title;

  @override
  State<RevealSteamURLPage> createState() => _RevealSteamURLPageState();
}

class _RevealSteamURLPageState extends State<RevealSteamURLPage> {
  late final Widget _cachedBrowser = BrowserWidget(
    url: widget.url,
    dependencyProvider:
        BrowserDependencyProvider.reverseChain([SteamLoginCookiesProvider()]),
    listener: BrowserListener.chain([SteamCookiesUploader()]),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: widget.buildAppbar(context, widget.title ?? "Steam"),
      body: _cachedBrowser,
    );
  }
}

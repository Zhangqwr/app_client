import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/api/cookie_jar.dart';
import 'package:cs2go_app/env_config.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/mixins/user_observer_mixin.dart';
import 'package:cs2go_app/packages/webview_javascript_bridge/webview_javascript_bridge.dart';
import 'package:cs2go_app/pages/browser/dependency_provider/app_version_provider.dart';
import 'package:cs2go_app/pages/browser/dependency_provider/language_code_provider.dart';
import 'package:cs2go_app/pages/browser/dependency_provider/token_provider.dart';
import 'package:cs2go_app/pages/browser/listeners/document_title_fetcher.dart';
import 'package:cs2go_app/pages/browser/message_handler/a_test_handler.dart';
import 'package:cs2go_app/pages/browser/message_handler/open_share_handler.dart';
import 'package:cs2go_app/pages/browser/message_handler/page_pop_handler.dart';
import 'package:cs2go_app/pages/browser/message_handler/page_push_handler.dart';
import 'package:cs2go_app/pages/browser/message_handler/page_tab_handler.dart';
import 'package:cs2go_app/pages/browser/message_handler/user_info_handler.dart';
import 'package:cs2go_app/pages/browser/mixin/dynamic_token_mixin.dart';
import 'package:cs2go_app/pages/login/model/login_data.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/platform_interface.dart';

import 'listeners/user_agent_modifier.dart';
import 'message_handler/update_document_title_handler.dart';

class BrowserPage extends StatefulWidget with AppbarBuilder {
  const BrowserPage({
    Key? key,
    @PathParam('url') required this.url,
    this.title,
    this.useDocumentTitle = true,
    this.useNavigationBar = true,
  }) : super(key: key);

  /// 加载的地址
  final String url;

  /// 标题。
  final String? title;

  /// 是否使用网页标题。开启后，会覆盖 [title]。默认true
  final bool useDocumentTitle;

  /// 是否开启导航栏。默认true。若关闭，[title]将不会显示，[useDocumentTitle]也会失效。
  final bool useNavigationBar;

  @override
  State<BrowserPage> createState() => _BrowserPageState();
}

class _BrowserPageState extends State<BrowserPage>
    with UserObserverMixin, DynamicTokenMixin {
  late final listener = BrowserListener.chain([
    UserAgentModifier(),
    if (widget.useNavigationBar && widget.useDocumentTitle)
      DocumentTitleFetcher(_updateTitle),
  ]);

  final WebViewJavaScriptBridge _bridge = WebViewJavaScriptBridge();

  String? _title;

  String get _displayTitle => _title ?? widget.title ?? '';

  _updateTitle(String? title) {
    setState(() {
      _title = title;
    });
  }

  late final Widget _cachedBrowser = BrowserWidget(
    url: widget.url,
    listener: listener,
    dependencyProvider: BrowserDependencyProvider.reverseChain([
      TokenProvider(),
      AppVersionProvider(),
      LanguageCodeProvider(),
    ]),
    javascriptBridge: _bridge,
    javascriptChannels: {
      JavascriptChannel(
        name: "default",
        onMessageReceived: (message) {
          _bridge.parseJavascriptMessage(message);
        },
      ),
      JavascriptChannel(
        name: "pages",
        onMessageReceived: (message) {
          _bridge.parseJavascriptMessage(message);
        },
      ),
    },
  );

  @override
  onUserLogin(LoginData user) async {
    await syncAuthorizationCookieToWebView(Env.envConfig.domain.wildcardDomain);
    // await syncAuthorizationCookieToWebView("192.168.1.13");
    final token = await MyCookie.authorizationCookie();
    if (token != null) {
      // loginChange：兼顾登录和登出，用success区别，也可以附加其他参数
      _bridge.sendMessage(
          function: 'loginChange',
          params: {"success": true, "token": token.value});
    } else {
      // loginChange：兼顾登录和登出，用success区别，也可以附加其他参数
      _bridge.sendMessage(function: 'loginChange', params: {"success": false});
    }
  }

  @override
  void initState() {
    super.initState();
    _bridge.addMessageHandler(JSMessageHandlerTester());
    _bridge.addMessageHandler(UserInfoHandler());
    _bridge.addMessageHandler(PageCloseHandler(context: context));
    _bridge.addMessageHandler(PageTabHandler(context: context));
    _bridge.addMessageHandler(PagePushHandler(context: context));
    _bridge.addMessageHandler(OpenShareHandler(context: context));
    _bridge.addMessageHandler(UpdateDocumentTitleHandler(_updateTitle));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: widget.useNavigationBar
          ? AppBar(
              centerTitle: true, title: widget.buildAppbarTitle(_displayTitle))
          : null,
      body: _cachedBrowser,
    );
  }
}

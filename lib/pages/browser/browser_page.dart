import 'dart:async';

import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/api/cookie_jar.dart';
import 'package:cs2go_app/env_config.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/mixins/user_observer_mixin.dart';
import 'package:cs2go_app/packages/webview_javascript_bridge/webview_javascript_bridge.dart';
import 'package:cs2go_app/pages/browser/dependency_provider/app_version_provider.dart';
import 'package:cs2go_app/pages/browser/dependency_provider/language_code_provider.dart';
import 'package:cs2go_app/pages/browser/dependency_provider/token_provider.dart';
import 'package:cs2go_app/pages/browser/listeners/document_title_fetcher.dart';
import 'package:cs2go_app/pages/browser/listeners/user_agent_modifier.dart';
import 'package:cs2go_app/pages/browser/message_handler/a_test_handler.dart';
import 'package:cs2go_app/pages/browser/message_handler/open_share_handler.dart';
import 'package:cs2go_app/pages/browser/message_handler/page_pop_handler.dart';
import 'package:cs2go_app/pages/browser/message_handler/page_push_handler.dart';
import 'package:cs2go_app/pages/browser/message_handler/page_tab_handler.dart';
import 'package:cs2go_app/pages/browser/message_handler/redirect_handler.dart';
import 'package:cs2go_app/pages/browser/message_handler/update_document_title_handler.dart';
import 'package:cs2go_app/pages/browser/message_handler/user_info_handler.dart';
import 'package:cs2go_app/pages/browser/mixin/dynamic_token_mixin.dart';
import 'package:cs2go_app/pages/login/model/login_data.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class BrowserPage extends StatefulWidget with AppbarBuilder {
  const BrowserPage({
    Key? key,
    @PathParam('url') required this.url,
    this.title,
    this.useDocumentTitle = true,
    this.useNavigationBar = true,
    this.useShortcutCloseButton = true,
  }) : super(key: key);

  /// 加载的地址
  final String url;

  /// 标题。
  final String? title;

  /// 是否使用网页标题。开启后，会覆盖 [title]。默认true
  final bool useDocumentTitle;

  /// 是否开启导航栏。默认true。若关闭，[title]将不会显示，[useDocumentTitle]也会失效。
  final bool useNavigationBar;

  /// 是否开启多次跳转页面后的快速关闭按钮。默认true。若为false，返回按钮会直接关闭页面
  final bool useShortcutCloseButton;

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

  /// 网页是否可以返回
  bool _canGoBack = false;
  _checkIfCanGoBack({Duration? delay}) async {
    if (delay != null) {
      await Future.delayed(delay);
    }
    final controller = await _webViewController.future;
    final canGoBack = await controller.canGoBack();
    if (_canGoBack == canGoBack) {
      return;
    }

    setState(() {
      _canGoBack = canGoBack;
    });
  }

  /// 控制器
  final _webViewController = Completer<WebViewController>();

  late final Widget _cachedBrowser = BrowserWidget(
    url: "http://192.168.203.205:4399/tests/device-info",
    listener: listener,
    webViewController: _webViewController,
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
      JavascriptChannel(
        name: "redirect",
        onMessageReceived: (message) {
          _bridge.parseJavascriptMessage(message);
        },
      ),
    },
  );

  _onAppBarBackButtonClick() async {
    if (widget.useShortcutCloseButton == false) {
      Navigator.of(context).pop();
      return;
    }
    final controller = await _webViewController.future;
    bool canBack = await controller.canGoBack();
    if (canBack == false) {
      Navigator.of(context).pop();
      return;
    }
    await controller.goBack();
    _checkIfCanGoBack();
  }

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
    _bridge.addMessageHandler(RedirectHandler(context: context));
    _bridge.addMessageHandler(OpenShareHandler(context: context));
    _bridge.addMessageHandler(UpdateDocumentTitleHandler(_updateTitle));
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: widget.useShortcutCloseButton
          ? Listener(
              child: _cachedBrowser,
              onPointerUp: (e) {
                _checkIfCanGoBack(delay: Duration(milliseconds: 400));
              },
            )
          : _cachedBrowser,
    );
  }

  AppBar? _buildAppBar() {
    return widget.useNavigationBar
        ? AppBar(
            centerTitle: true,
            title: widget.buildAppbarTitle(_displayTitle),
            leading: _buildAppBarLeftActions(),
            leadingWidth: _canGoBack ? 88 : null,
          )
        : null;
  }

  Widget _buildAppBarLeftActions() {
    if (_canGoBack) {
      return Row(
        children: [
          IconButton(
            padding: EdgeInsets.only(left: 15),
            alignment: Alignment.centerLeft,
            constraints: BoxConstraints(maxWidth: 44),
            icon: IconFont(
              IconNames.icon_return,
              size: 14,
            ),
            onPressed: _onAppBarBackButtonClick,
          ),
          IconButton(
            icon: const Icon(Icons.clear, color: Colors.black),
            constraints: BoxConstraints(maxWidth: 44),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ],
      );
    }
    return IconButton(
      padding: EdgeInsets.only(left: 15),
      alignment: Alignment.centerLeft,
      constraints: BoxConstraints(maxWidth: 44),
      icon: IconFont(
        IconNames.icon_return,
        size: 14,
      ),
      onPressed: _onAppBarBackButtonClick,
    );
  }
}

library browser;

import 'dart:async';
import 'dart:io';

import 'package:cs2go_app/env_config.dart';
import 'package:cs2go_app/packages/webview_bridge/bridge.dart';
import 'package:cs2go_app/pages/browser/message_handler/a_test_handler.dart';
import 'package:cs2go_app/pages/browser/message_handler/page_close_handler.dart';
import 'package:cs2go_app/pages/browser/message_handler/user_info_handler.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/widgets/browser/progress_bar.dart';
import 'package:cs2go_app/widgets/state_future_builder.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

part 'browser_dependency.dart';
part 'browser_dependency_provider.dart';
part 'browser_listener.dart';

/// 浏览器页面
class BrowserWidget extends StatefulWidget {
  const BrowserWidget({
    Key? key,
    required this.url,
    this.listener,
    this.dependencyProvider,
    this.javascriptChannels,
  }) : super(key: key);

  /// 加载的地址
  final String url;

  /// webview的事件监听器
  final BrowserListener? listener;

  /// 依赖提供
  final BrowserDependencyProvider? dependencyProvider;

  /// js channel
  final Set<JavascriptChannel>? javascriptChannels;

  @override
  State<BrowserWidget> createState() => _BrowserWidgetState();
}

class _BrowserWidgetState extends State<BrowserWidget> {
  /// 进度跟踪
  final StreamController<int> _progressController = StreamController();

  /// WebView的控制器，异步获取
  final Completer<WebViewController> _webViewController =
      Completer<WebViewController>();

  final WebViewFlutterJavaScriptBridge _bridge =
      WebViewFlutterJavaScriptBridge();

  _dispatchWebViewCreatedEvent(WebViewController controller) {
    _webViewController.complete(controller);
    _bridge.updateWebViewController(controller);
    widget.listener?.onWebViewCreated(controller, context);
  }

  FutureOr<NavigationDecision> _dispatchNavigationDecisionEvent(
      NavigationRequest request) async {
    return NavigationDecision.navigate;
  }

  _dispatchPageStartedEvent(String url) async {
    if (widget.listener == null) {
      return;
    }
    widget.listener
        ?.onWebViewStartLoad(await _webViewController.future, url, context);
  }

  _dispatchProgressEvent(int progress) async {
    _progressController.add(progress);
    if (widget.listener == null) {
      return;
    }
    widget.listener?.onWebViewProgressChanged(
        await _webViewController.future, progress, context);
  }

  _dispatchFinishedEvent(String url) async {
    Log.d('BrowserWidget load finished. ($url})');
    if (widget.listener == null) {
      return;
    }
    widget.listener
        ?.onWebViewFinishLoad(await _webViewController.future, url, context);
  }

  _dispatchErrorEvent(WebResourceError error) async {
    if (widget.listener == null) {
      return;
    }
    widget.listener
        ?.onWebViewError(await _webViewController.future, error, context);
  }

  @override
  void initState() {
    super.initState();
    if (Platform.isAndroid) {
      WebView.platform = SurfaceAndroidWebView();
    }
    _bridge.addMessageHandler(JSMessageHandlerTester());
    _bridge.addMessageHandler(UserInfoHandler());
    _bridge.addMessageHandler(PageCloseHandler(context: context));
  }

  @override
  Widget build(BuildContext context) {
    if (widget.dependencyProvider == null) {
      return _buildMainWidget(null);
    }
    return StateFutureBuilder<BrowserDependency>(
      future: widget.dependencyProvider!.generateDependency(widget.url),
      errorWidgetBuilder: (BuildContext context, Object error) {
        return Text(error.toString());
      },
      builder: (BuildContext context, BrowserDependency dependency) {
        return _buildMainWidget(dependency);
      },
    );
  }

  Widget _buildMainWidget(BrowserDependency? dependency) {
    return Stack(
      children: [
        WebView(
          initialUrl: widget.url,
          javascriptMode: JavascriptMode.unrestricted,
          javascriptChannels: {
            JavascriptChannel(
              name: "default",
              onMessageReceived: (message) {
                _bridge.parseJavascriptMessage(message);
              },
            ),
            JavascriptChannel(
              name: "native",
              onMessageReceived: (message) {
                _bridge.parseJavascriptMessage(message);
              },
            ),
          },
          navigationDelegate: _dispatchNavigationDecisionEvent,
          onWebViewCreated: _dispatchWebViewCreatedEvent,
          onPageStarted: _dispatchPageStartedEvent,
          onProgress: _dispatchProgressEvent,
          onPageFinished: _dispatchFinishedEvent,
          onWebResourceError: _dispatchErrorEvent,
          debuggingEnabled: (Env.envConfig.appMode == EnvName.debug),
          initialCookies: dependency?.initialCookies ?? const <WebViewCookie>[],
        ),
        Positioned(
          child: ProgressBar(progress: _progressController.stream),
          top: 0,
          left: 0,
          right: 0,
          height: 1,
        ),
      ],
    );
  }
}

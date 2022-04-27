import 'dart:async';

import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/env_config.dart';
import 'package:cs2go_app/pages/browser/listeners/browser_listener.dart';
import 'package:cs2go_app/pages/browser/widgets/progress_bar.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// 浏览器页面
class BrowserWidget extends StatefulWidget with AppbarBuilder {
  const BrowserWidget({
    Key? key,
    @PathParam('url') required this.url,
    this.title,
    this.useDocumentTitle = false,
    this.listener,
  }) : super(key: key);

  /// 加载的地址
  final String url;

  /// 标题。
  final String? title;

  /// 是否使用网页标题。开启后，会覆盖 [title]。默认false
  final bool useDocumentTitle;

  /// webview的事件监听器
  final BrowserListener? listener;

  @override
  State<BrowserWidget> createState() => _BrowserWidgetState();
}

class _BrowserWidgetState extends State<BrowserWidget> {
  /// 进度跟踪
  final StreamController<int> _progressController = StreamController();

  /// WebView的控制器，异步获取
  final Completer<WebViewController> _webViewController =
      Completer<WebViewController>();

  String? _appBarTitle = 'CS2GO';

  _updateAppBar(String? title, bool update) {
    _appBarTitle = title;
    if (!update) {
      return;
    }
    setState(() {});
  }

  _updateNavigatorBarTitle() async {
    final ret = await _webViewController.future;
    final title = await ret.getTitle();
    _updateAppBar(title, true);
  }

  _dispatchWebViewCreatedEvent(WebViewController controller) {
    _webViewController.complete(controller);
    widget.listener?.onWebViewCreated(controller);
  }

  FutureOr<NavigationDecision> _dispatchNavigationDecisionEvent(
      NavigationRequest request) async {
    if (widget.listener == null) {
      return NavigationDecision.navigate;
    }
    final controller = await _webViewController.future;
    return widget.listener!.webViewShouldLoadRequest(controller, request);
  }

  _dispatchPageStartedEvent(String url) async {
    if (widget.listener == null) {
      return;
    }
    widget.listener?.onWebViewStartLoad(await _webViewController.future, url);
  }

  _dispatchProgressEvent(int progress) async {
    _progressController.add(progress);
    if (widget.listener == null) {
      return;
    }
    widget.listener
        ?.onWebViewProgressChanged(await _webViewController.future, progress);
  }

  _dispatchFinishedEvent(String url) async {
    if (widget.useDocumentTitle) {
      _updateNavigatorBarTitle();
    }
    if (widget.listener == null) {
      return;
    }
    widget.listener?.onWebViewFinishLoad(await _webViewController.future, url);
  }

  @override
  void initState() {
    super.initState();
    _updateAppBar(widget.title, false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: widget.buildAppbar(context, _appBarTitle),
      body: Stack(
        children: [
          WebView(
            initialUrl: widget.url,
            javascriptMode: JavascriptMode.unrestricted,
            navigationDelegate: _dispatchNavigationDecisionEvent,
            onWebViewCreated: _dispatchWebViewCreatedEvent,
            onPageStarted: _dispatchPageStartedEvent,
            onProgress: _dispatchProgressEvent,
            onPageFinished: _dispatchFinishedEvent,
            debuggingEnabled: (Env.envConfig.appMode == EnvName.debug),
          ),
          Positioned(
            child: ProgressBar(progress: _progressController.stream),
            top: 0,
            left: 0,
            right: 0,
            height: 1,
          ),
        ],
      ),
    );
  }
}

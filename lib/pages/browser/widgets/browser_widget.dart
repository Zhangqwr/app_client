import 'dart:async';

import 'package:cs2go_app/env_config.dart';
import 'package:cs2go_app/pages/browser/listeners/browser_listener.dart';
import 'package:cs2go_app/pages/browser/widgets/progress_bar.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// 浏览器页面
class BrowserWidget extends StatefulWidget {
  const BrowserWidget({
    Key? key,
    required this.url,
    this.listener,
  }) : super(key: key);

  /// 加载的地址
  final String url;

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
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        WebView(
          initialUrl: widget.url,
          javascriptMode: JavascriptMode.unrestricted,
          navigationDelegate: _dispatchNavigationDecisionEvent,
          onWebViewCreated: _dispatchWebViewCreatedEvent,
          onPageStarted: _dispatchPageStartedEvent,
          onProgress: _dispatchProgressEvent,
          onPageFinished: _dispatchFinishedEvent,
          onWebResourceError: _dispatchErrorEvent,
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
    );
  }
}

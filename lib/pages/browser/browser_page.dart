import 'dart:async';

import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/env_config.dart';
import 'package:cs2go_app/pages/browser/widgets/progress_bar.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// 浏览器页面
class BrowserPage extends StatefulWidget with AppbarBuilder {
  const BrowserPage({
    Key? key,
    @PathParam('url') required this.url,
    this.title,
    this.useDocumentTitle = false,
  }) : super(key: key);

  /// 加载的地址
  final String url;

  /// 标题。
  final String? title;

  /// 是否使用网页标题。开启后，会覆盖 [title]。默认false
  final bool useDocumentTitle;

  @override
  State<BrowserPage> createState() => _BrowserPageState();
}

class _BrowserPageState extends State<BrowserPage> {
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

  _dispatchOnFinishedEvent(String url) {
    if (widget.useDocumentTitle) {
      _updateNavigatorBarTitle();
    }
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
            onWebViewCreated: (controller) {
              _webViewController.complete(controller);
            },
            onPageStarted: (url) {},
            onProgress: (progress) {
              _progressController.add(progress);
            },
            onPageFinished: _dispatchOnFinishedEvent,
            debuggingEnabled: (Env.envConfig.appMode == "debug"),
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

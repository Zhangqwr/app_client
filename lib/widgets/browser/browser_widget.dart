library browser;

import 'dart:async';
import 'dart:io';

import 'package:cs2go_app/env_config.dart';
import 'package:cs2go_app/packages/webview_javascript_bridge/webview_javascript_bridge.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/widgets/browser/browser_navigation_resolver.dart';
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
    this.javascriptBridge,
    this.javascriptChannels,
    this.navigationResolver,
    this.webViewController,
  }) : super(key: key);

  /// 加载的地址
  final String url;

  /// webview的事件监听器
  final BrowserListener? listener;

  /// 依赖提供
  final BrowserDependencyProvider? dependencyProvider;

  /// js channel
  final Set<JavascriptChannel>? javascriptChannels;

  /// 和js通讯的bridge
  final WebViewJavaScriptBridge? javascriptBridge;

  /// 导航决策
  final BrowserNavigationResolver? navigationResolver;

  /// 控制器
  final Completer<WebViewController>? webViewController;

  @override
  State<BrowserWidget> createState() => _BrowserWidgetState();
}

class _BrowserWidgetState extends State<BrowserWidget> {
  /// 进度跟踪
  final StreamController<int> _progressController =
      StreamController<int>.broadcast();

  late final Completer<WebViewController> _innerWebViewController =
      Completer<WebViewController>();

  /// WebView的控制器，异步获取
  Completer<WebViewController> get _webViewController =>
      widget.webViewController ?? _innerWebViewController;

  late final WebViewJavaScriptBridge _defaultBridge = WebViewJavaScriptBridge();

  /// 记录指定的url webview事件是否被调用过。
  /// { url: { event: bool } }
  late final Map<String, Map<String, bool>> _eventMap = {};
  _initEventMapForURL(String url) {
    if (_eventMap[url] != null) {
      return;
    }
    _eventMap[url] = {};
  }

  /// 检查一个url对应的事件是否触发过
  bool _ifEventFired(String event, String url) {
    _initEventMapForURL(url);
    final map = _eventMap[url];
    // _initEventMapForURL 保证了map一定有值
    return map![url] == true;
  }

  /// 标记一个事件触发过
  _fireEvent(String event, String url) {
    _initEventMapForURL(url);
    var map = _eventMap[url];
    map![event] = true;
  }

  WebViewJavaScriptBridge get _bridge =>
      widget.javascriptBridge ?? _defaultBridge;

  _dispatchWebViewCreatedEvent(WebViewController controller) {
    if (!mounted) {
      return;
    }
    if (!_webViewController.isCompleted) {
      _webViewController.complete(controller);
    }
    _bridge.updateWebViewController(controller);
    widget.listener?.onWebViewCreated(controller, this);
  }

  FutureOr<NavigationDecision> _dispatchNavigationDecisionEvent(
      NavigationRequest request) async {
    if (!mounted) {
      return NavigationDecision.prevent;
    }
    if (widget.navigationResolver != null) {
      return widget.navigationResolver!
          .resolve(request, await _webViewController.future, context);
    }
    return NavigationDecision.navigate;
  }

  _dispatchPageStartedEvent(String url) async {
    if (!mounted ||
        widget.listener == null ||
        _ifEventFired("_dispatchPageStartedEvent", url)) {
      return;
    }
    _fireEvent("_dispatchPageStartedEvent", url);
    widget.listener
        ?.onWebViewStartLoad(await _webViewController.future, url, this);
  }

  _dispatchProgressEvent(int progress) async {
    /// 内部组件报告进度
    _progressController.add(progress);

    /// 向外部报告，可以先判断是否需要
    if (!mounted || widget.listener == null) {
      return;
    }
    widget.listener?.onWebViewProgressChanged(
        await _webViewController.future, progress, this);
  }

  _dispatchFinishedEvent(String url) async {
    Log.d('BrowserWidget load finished. ($url})');
    if (!mounted ||
        widget.listener == null ||
        _ifEventFired("_dispatchFinishedEvent", url)) {
      return;
    }
    _fireEvent("_dispatchFinishedEvent", url);
    widget.listener
        ?.onWebViewFinishLoad(await _webViewController.future, url, this);
  }

  _dispatchErrorEvent(WebResourceError error) async {
    if (!mounted || widget.listener == null) {
      return;
    }
    widget.listener
        ?.onWebViewError(await _webViewController.future, error, this);
  }

  @override
  void initState() {
    super.initState();
    if (Platform.isAndroid) {
      WebView.platform = SurfaceAndroidWebView();
    }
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
    if (dependency != null) {
      Log.d('build WebView with $dependency.\n initUrl: ${widget.url}');
    }
    return Stack(
      children: [
        WebView(
          initialUrl: widget.url,
          javascriptMode: JavascriptMode.unrestricted,
          javascriptChannels: widget.javascriptChannels,
          navigationDelegate: _dispatchNavigationDecisionEvent,
          onWebViewCreated: _dispatchWebViewCreatedEvent,
          onPageStarted: _dispatchPageStartedEvent,
          onProgress: _dispatchProgressEvent,
          onPageFinished: _dispatchFinishedEvent,
          onWebResourceError: _dispatchErrorEvent,
          debuggingEnabled: (Env.envConfig.isDebugMode),
          initialCookies: dependency?.initialCookies ?? const <WebViewCookie>[],
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: 1,
          child: ProgressBar(progress: _progressController.stream),
        ),
      ],
    );
  }
}

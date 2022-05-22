import 'package:cs2go_app/packages/webview_javascript_bridge/webview_javascript_bridge.dart';
import 'package:cs2go_app/pages/browser/dependency_provider/app_version_provider.dart';
import 'package:cs2go_app/pages/browser/dependency_provider/token_provider.dart';
import 'package:cs2go_app/pages/browser/listeners/document_title_fetcher.dart';
import 'package:cs2go_app/pages/browser/listeners/user_agent_modifier.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/platform_interface.dart';

class BrowserTestPage extends StatefulWidget with AppbarBuilder {
  const BrowserTestPage({Key? key}) : super(key: key);

  @override
  State<BrowserTestPage> createState() => _BrowserTestPageState();
}

class _BrowserTestPageState extends State<BrowserTestPage> {
  late final listener = BrowserListener.chain([
    UserAgentModifier(),
    DocumentTitleFetcher(_updateTitle),
  ]);
  final WebViewJavaScriptBridge _bridge = WebViewJavaScriptBridge();

  String? _title;
  _updateTitle(String? title) {
    setState(() {
      _title = title;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: widget.buildAppbarTitle('WebViewJavaScriptBridge'),
        actions: [
          widget.buildAppbarTextAction(
            title: 'call js',
            action: () async {
              final ret = await _bridge
                  .sendMessage(function: 'jsFunc', params: {"foo": "bar"});
              toastInfo('js return: $ret');
            },
          )
        ],
      ),
      body: BrowserWidget(
        url: 'http://192.168.1.13:4399/tests/device-info',
        listener: listener,
        dependencyProvider: BrowserDependencyProvider.reverseChain([
          TokenProvider(),
          AppVersionProvider(),
        ]),
        javascriptBridge: _bridge,
        javascriptChannels: {
          JavascriptChannel(
            name: "default",
            onMessageReceived: (message) {
              _bridge.parseJavascriptMessage(message);
            },
          ),
        },
      ),
    );
  }
}

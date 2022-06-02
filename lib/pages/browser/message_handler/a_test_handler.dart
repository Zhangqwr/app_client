import 'dart:async';

import 'package:cs2go_app/packages/webview_javascript_bridge/webview_javascript_bridge.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// JS端关闭页面的处理器
class JSMessageHandlerTester implements BridgeJavascriptMessageHandler {
  JSMessageHandlerTester();

  @override
  FutureOr<dynamic>? handleMessage(
      BridgeMessage message, WebViewController controller) {
    Log.d('JSMessageHandlerTester did receive message: $message');
    return message.params;
  }

  @override
  FutureOr<bool> canHandleMessage(
      BridgeMessage message, WebViewController controller) {
    return message.action.contains('tester');
  }
}

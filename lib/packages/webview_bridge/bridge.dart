import 'dart:convert';

import 'package:cs2go_app/packages/webview_bridge/java_script_message_parser.dart';
import 'package:cs2go_app/packages/webview_bridge/message_handler.dart';
import 'package:cs2go_app/packages/webview_bridge/url_java_script_message_parser.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// An bridge for sending messages between Flutter and JavaScript in flutter_webview.
class WebViewFlutterJavaScriptBridge {
  /// JavascriptMessage's parser
  final JavascriptMessageParser messageParser;
  WebViewFlutterJavaScriptBridge({
    this.messageParser = const URLJavaScriptMessageParser(),
  });

  /// all handlers
  final List<BridgeJavascriptMessageHandler> _handlers = [];
  addMessageHandler(BridgeJavascriptMessageHandler handler) {
    _handlers.add(handler);
  }

  WebViewController? _webViewController;
  updateWebViewController(WebViewController controller) {
    _webViewController = controller;
  }

  /// parse JavascriptMessage
  parseJavascriptMessage(JavascriptMessage message) async {
    assert(_webViewController != null,
        "message can not be handled without a WebViewController");
    bool handled = false;
    final bridgeMessage = messageParser.parse(message);
    for (final handler in _handlers) {
      final canHandle =
          await handler.canHandleMessage(bridgeMessage, _webViewController!);
      if (!canHandle) {
        continue;
      }
      handled = true;
      final ret =
          await handler.handleMessage(bridgeMessage, _webViewController!);
      if (bridgeMessage.callbackId != null &&
          bridgeMessage.callbackId!.isNotEmpty) {
        final Map<String, dynamic> result = {
          "callbackId": bridgeMessage.callbackId
        };
        if (ret != null) {
          result.addAll(ret);
        }
        await sendMessage(
            function: "justForJavaScriptCallback", params: result);
      }
    }
    assert(handled == true, 'a message not handled. $bridgeMessage');
  }

  /// 发送消息到js
  /// [function]JS方法标识。
  /// [params]传递的参数
  Future<String?> sendMessage(
      {required String function, Object? params}) async {
    assert(_webViewController != null,
        "message can not send without a WebViewController");
    final Map<String, dynamic> message = {
      "func": function,
      "params": params,
    };
    final jsonMessage = json.encode(message);

    /// json string
    final ret = await _webViewController?.runJavascriptReturningResult("""
        window._getWebViewJavaScriptBridge()._receiveMessage($jsonMessage);
        """);
    return ret;
  }
}

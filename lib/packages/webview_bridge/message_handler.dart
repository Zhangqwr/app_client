import 'dart:async';

import 'package:cs2go_app/packages/webview_bridge/bridge_message.dart';
import 'package:webview_flutter/webview_flutter.dart';

typedef MessageHandlerJSONResult = Map<String, dynamic>;

/// js的消息处理者
abstract class BridgeJavascriptMessageHandler {
  // 默认的失败回调
  static const defaultFailResult = {"result": false};

  // 默认的成功回调
  static const defaultSuccessResult = {"result": true};

  /// 决定是否处理该消息
  FutureOr<bool> canHandleMessage(
      BridgeMessage message, WebViewController controller);

  /// 具体的处理过程
  FutureOr<MessageHandlerJSONResult>? handleMessage(
      BridgeMessage message, WebViewController controller);
}

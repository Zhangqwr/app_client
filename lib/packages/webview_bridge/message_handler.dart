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

  /// js端指定的function
  String get identifier;

  /// 具体的处理过程
  FutureOr<MessageHandlerJSONResult>? handleMessage(
      BridgeMessage message, WebViewController controller);
}

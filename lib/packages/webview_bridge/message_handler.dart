import 'dart:async';

import 'package:cs2go_app/packages/webview_bridge/bridge_message.dart';

typedef MessageHandlerJSONResult = Map<String, dynamic>;

/// js的消息处理者
abstract class BridgeJavascriptMessageHandler {
  /// js端指定的function
  String get identifier;

  /// 具体的处理过程
  FutureOr<MessageHandlerJSONResult>? handleMessage(BridgeMessage message);
}

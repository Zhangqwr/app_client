import 'package:webview_flutter/platform_interface.dart';

/// 从JavascriptMessage解析后的消息结构
class BridgeMessage {
  /// 原始消息
  final JavascriptMessage originMessage;

  /// 回调js的id
  final String? callbackId;

  /// js传递的参数
  final Map<String, dynamic>? params;

  /// 处理该message的handler标识。如：modules/function
  final String target;

  BridgeMessage(
      {required this.originMessage,
      this.callbackId,
      this.params,
      this.target = "ERROR_TARGET"});

  BridgeMessage.empty()
      : originMessage = const JavascriptMessage(''),
        callbackId = null,
        params = null,
        target = "ERROR_TARGET";

  @override
  toString() {
    return "[BridgeMessage] target: $target, params: $params, callbackId: $callbackId";
  }
}

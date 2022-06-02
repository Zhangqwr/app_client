part of webview_javascript_bridge;

/// 从JavascriptMessage解析后的消息结构
class BridgeMessage {
  /// 原始消息
  final JavascriptMessage originMessage;

  /// 该消息使用的Channel
  final String channel;

  /// 该消息对应的动作
  final String action;

  /// 回调js的id
  final String? callbackId;

  /// js传递的参数
  final dynamic params;

  BridgeMessage({
    required this.originMessage,
    required this.channel,
    required this.action,
    this.callbackId,
    this.params,
  });

  @override
  toString() {
    return "[BridgeMessage] channel: $channel, action: $action, params: $params, callbackId: $callbackId";
  }
}

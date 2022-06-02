part of webview_javascript_bridge;

/// js的消息处理者
abstract class BridgeJavascriptMessageHandler {
  // 默认的失败回调
  static const defaultFailResult = {"result": false};

  // 默认的成功回调
  static const defaultSuccessResult = {"result": true};

  /// 决定是否处理该消息
  FutureOr<bool> canHandleMessage(
      BridgeMessage message, WebViewController controller);

  /// 具体的处理过程。
  /// 返回值类型应该跟JS端对应。
  ///
  /// {@tool snippet}
  ///
  /// 若存在如下TS调用
  /// ```ts
  /// webViewJavaScriptBridge.sendMessage〈number〉()
  /// ```
  /// 其期望返回number类型，这里就直接返回一个number。
  ///
  /// {@end-tool}
  ///
  /// 若期望返回对象类型或其他可被dart支持的JSON类型，这里可以直接返回对应类型。
  /// 如：Map, Array<Map>
  FutureOr<dynamic>? handleMessage(
      BridgeMessage message, WebViewController controller);
}

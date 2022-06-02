part of webview_javascript_bridge;

typedef Resolver = FutureOr<bool> Function(
    BridgeMessage message, WebViewController controller);
typedef Handler = FutureOr<dynamic> Function(
    BridgeMessage message, WebViewController controller);

class ClosureMessageHandler implements BridgeJavascriptMessageHandler {
  final Resolver resolver;
  final Handler handler;

  ClosureMessageHandler({required this.resolver, required this.handler});

  @override
  FutureOr<bool> canHandleMessage(
      BridgeMessage message, WebViewController controller) {
    return resolver(message, controller);
  }

  @override
  FutureOr<dynamic>? handleMessage(
      BridgeMessage message, WebViewController controller) {
    return handler(message, controller);
  }
}

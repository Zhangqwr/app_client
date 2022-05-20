import 'package:cs2go_app/packages/webview_bridge/bridge_message.dart';
import 'package:webview_flutter/platform_interface.dart';

abstract class JavascriptMessageParser {
  BridgeMessage parse(JavascriptMessage message);
}

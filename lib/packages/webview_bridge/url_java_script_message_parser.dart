import 'dart:convert';

import 'package:cs2go_app/packages/webview_bridge/bridge_message.dart';
import 'package:cs2go_app/packages/webview_bridge/java_script_message_parser.dart';
import 'package:webview_flutter/platform_interface.dart';

/// require message format scheme://modules/action?args=jsonstring
class URLJavaScriptMessageParser implements JavascriptMessageParser {
  const URLJavaScriptMessageParser();

  @override
  BridgeMessage parse(JavascriptMessage message) {
    final url = Uri.parse(message.message);
    final target = url.host + url.path;
    final args = <String, dynamic>{};
    String? callbackId;
    if (url.hasQuery) {
      final query = url.queryParameters["args"];
      if (query != null) {
        // url.queryParameters已经进行过decode，无需再次进行
        // final decoded = Uri.decodeComponent(query);
        final t = json.decode(query) as Map<String, dynamic>;
        args.addAll(t);

        /// 删除callbackId
        if (args["callbackId"] != null) {
          callbackId = args["callbackId"] as String?;
          args.remove("callbackId");
        }
      }
    }
    return BridgeMessage(
      target: target,
      params: args,
      callbackId: callbackId,
      originMessage: message,
    );
  }
}

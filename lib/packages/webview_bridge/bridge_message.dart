import 'dart:convert';

import 'package:cs2go_app/utils/flutter_log.dart';

class BridgeMessage {
  /// 回调js的id
  final String? callbackId;

  /// js传递的参数
  final Map<String, dynamic>? params;

  /// 处理该message的handler标识
  final String target;

  BridgeMessage({this.callbackId, this.params, this.target = "ERROR_TARGET"});

  BridgeMessage.empty()
      : callbackId = null,
        params = null,
        target = "ERROR_TARGET";

  @override
  toString() {
    return "[BridgeMessage] target: $target, params: $params, callbackId: $callbackId";
  }

  factory BridgeMessage.fromEncodedString(String string) {
    Log.d('decoding message from $string');
    try {
      final map = jsonDecode(string);
      if (map == null) {
        return BridgeMessage.empty();
      }
      return BridgeMessage(
          callbackId: map['callbackId'] as String?,
          params: map['params'] as Map<String, dynamic>?,
          target: map['func'] as String);
    } catch (e) {
      assert(true, e);
      return BridgeMessage.empty();
    }
  }
}

class MessagingDecoder {
  String? decode(Map<String, dynamic> message) {
    /// 单字段解析
    final actionKeys = ["action", "jump_to"]
        .where((e) => message.keys.contains(e))
        .toList(growable: false);
    if (actionKeys.isNotEmpty) {
      return message[actionKeys.first] as String?;
    }

    /// 多个 action 拼凑
    final values = message.keys
        .where((element) => element.contains('action'))
        .toList(growable: false)
      ..sort();
    final action = values.map((e) => message[e] as String).join();
    return action;
  }
}

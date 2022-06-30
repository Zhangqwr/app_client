class MessagingDecoder {
  String? decode(Map<String, dynamic> message) {
    /// 单字段解析
    if (message.keys.contains('action')) {
      return message['action'] as String?;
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

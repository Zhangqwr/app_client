import 'package:flutter/services.dart';

/// 前缀格式化器
class PrefixTextInputFormatter extends TextInputFormatter {
  /// 添加或去除的前缀
  final String value;

  /// 是否启用删除模式。默认 false
  final bool cutMode;

  PrefixTextInputFormatter({
    required this.value,
    this.cutMode = false,
  });
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.isEmpty) {
      return newValue;
    }
    if (cutMode && newValue.text.startsWith(value)) {
      final string =
          newValue.text.substring(value.length, newValue.text.length);
      return newValue.copyWith(
        text: string,
        selection: TextSelection.collapsed(offset: string.length),
      );
    }
    if (!cutMode && !newValue.text.startsWith(value)) {
      final string = value + newValue.text;
      return newValue.copyWith(
        text: string,
        selection: TextSelection.collapsed(offset: string.length),
      );
    }
    return newValue;
  }
}

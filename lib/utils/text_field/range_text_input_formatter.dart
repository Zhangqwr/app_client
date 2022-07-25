import 'package:cs2go_app/extensions/string.dart';
import 'package:flutter/services.dart';

class RangeTextInputFormatter extends TextInputFormatter {
  final String? from;
  final String? to;
  bool autoFixWhenLessThenFrom;
  bool autoFixWhenGreaterThenTo;

  late final double _fromValue;
  late final double _toValue;

  RangeTextInputFormatter({
    this.from,
    this.to,
    this.autoFixWhenLessThenFrom = false,
    this.autoFixWhenGreaterThenTo = false,
  }) {
    _fromValue = from != null ? double.parse(from!) : double.negativeInfinity;
    _toValue = to != null ? double.parse(to!) : double.infinity;
  }

  TextEditingValue formatValue(TextEditingValue value) {
    try {
      final newText = value.text.trimCurrencySymbol();
      final number = double.parse(newText);

      /// 最小值。输入位数 >= 最小值位数才进行判断
      if (from != null && autoFixWhenLessThenFrom && number < _fromValue) {
        return TextEditingValue(
          text: from!,
          selection: TextSelection.collapsed(offset: from!.length),
        );
      }

      /// 最大值
      if (to != null && autoFixWhenGreaterThenTo && number > _toValue) {
        return TextEditingValue(
          text: to!,
          selection: TextSelection.collapsed(offset: to!.length),
        );
      }
    } catch (_) {}
    return value.copyWith(
        selection: TextSelection.collapsed(offset: value.text.length));
  }

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    /// 删除过程中不处理
    if (newValue.text.length < oldValue.text.length ||
        (from == null && to == null)) {
      return newValue;
    }
    // Log.d('range from ${oldValue.text} to ${newValue.text}');
    return formatValue(newValue);
  }
}

import 'package:cs2go_app/extensions/string.dart';
import 'package:flutter/services.dart';

class RangeTextInputFormatter extends TextInputFormatter {
  final String? from;
  final String? to;

  late final double _fromValue;
  late final double _toValue;

  RangeTextInputFormatter({this.from, this.to}) {
    _fromValue = from != null ? double.parse(from!) : double.negativeInfinity;
    _toValue = to != null ? double.parse(to!) : double.infinity;
  }

  TextEditingValue formatValue(TextEditingValue value, {bool force = false}) {
    try {
      final newText = value.text.trimCurrencyIdentifier();
      final number = double.parse(newText);

      /// 最小值。输入位数 >= 最小值位数才进行判断
      if (from != null &&
          (force || newText.length >= from!.length) &&
          number < _fromValue) {
        return TextEditingValue(
          text: from!,
          selection: TextSelection.collapsed(offset: from!.length),
        );
      }

      /// 最大值
      if (to != null && number > _toValue) {
        return TextEditingValue(
          text: to!,
          selection: TextSelection.collapsed(offset: to!.length),
        );
      }
    } catch (_) {
      if (from != null) {
        return TextEditingValue(
          text: from!,
          selection: TextSelection.collapsed(offset: from!.length),
        );
      }
    }
    return value;
  }

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    /// 删除过程中不处理
    if (newValue.text.length < oldValue.text.length ||
        (from == null && to == null)) {
      return newValue;
    }
    // Flog('range from ${oldValue.text} to ${newValue.text}');
    return formatValue(newValue);
  }
}

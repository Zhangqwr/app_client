import 'package:cs2go_app/utils/flutter_log.dart';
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

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    Flog('from ${oldValue.text} to ${newValue.text}');

    /// 删除过程中不处理
    if (newValue.text.length < oldValue.text.length) {
      return newValue;
    }
    try {
      /// 最小值。输入位数 >= 最小值位数才进行判断
      if (from != null &&
          newValue.text.length >= from!.length &&
          double.parse(newValue.text) < _fromValue) {
        return TextEditingValue(
          text: from!,
          selection: TextSelection.collapsed(offset: from!.length),
        );
      }

      /// 最大值
      if (to != null && double.parse(newValue.text) > _toValue) {
        return TextEditingValue(
          text: to!,
          selection: TextSelection.collapsed(offset: to!.length),
        );
      }
    } catch (_) {}
    return newValue;
  }
}

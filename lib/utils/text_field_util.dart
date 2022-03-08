import 'package:flutter/services.dart';

// TextField相关的自定义设置
class CustomTextFieldDefines {
  // 键盘类型（带小数点的数字）
  static TextInputType inputTypeDecimals =
      const TextInputType.numberWithOptions(decimal: true);

// 键盘类型（带小数点的数字）
  static TextInputType inputTypeNumber = TextInputType.number;

// 输入验证（合法的整数或小数）
  static List<TextInputFormatter>? inputFormatterIntegerAndDecimals = [
    FilteringTextInputFormatter.allow(
        RegExp(r'((^[1-9]\d*)|(^[0]{1}))(\.\d{0,2})?')),
  ];

// 输入验证（合法的整数）
  static List<TextInputFormatter>? inputFormatterInteger = [
    FilteringTextInputFormatter.allow(
        RegExp(r'((^[1-9]\d*)|(^[0]{1}))')),
  ];
}

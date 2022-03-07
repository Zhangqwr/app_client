import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// TextField相关的自定义设置
class CustomTextFieldDefines {
  // 键盘类型（带小数点的数字）
  static TextInputType inputTypeDecimals =
      TextInputType.numberWithOptions(decimal: true);

// 键盘类型（带小数点的数字）
  static TextInputType inputTypeNumber = TextInputType.number;

// 输入验证（只允许输入一个小数点）
  static List<TextInputFormatter>? inputFormatterDecimals = [
    FilteringTextInputFormatter.allow(
        RegExp(r'((^[1-9](\d+)?)|(^[0]{1}))\.{0,1}\d{0,2}')),
  ];
}

import 'dart:math';

import 'package:cs2go_app/utils/regs.dart';
import 'package:cs2go_app/utils/text_field/text_editing_value_extension.dart';
import 'package:flutter/services.dart';

/// 当用户输入333.结束后，如何格式化
enum DecimalDotFormatter {
  /// 删除 .
  delete,

  /// 添加 0
  appendZero,
}

class DecimalTextInputFormatter extends TextInputFormatter {
  /// 整数部分的最大长度。>0 。为空则不限制，默认。
  final int? maxIntegerLength;

  /// 小数部分的最大长度。>=0 。为空则不限制，默认。
  final int? maxDecimalLength;

  /// 当用户输入 xxx. 结束后，如何格式化
  final DecimalDotFormatter dotFormatter;

  /// 是否对于 xxx. 的输入进行格式化
  bool enableDotFormatter;

  DecimalTextInputFormatter({
    this.maxIntegerLength,
    this.maxDecimalLength,
    this.dotFormatter = DecimalDotFormatter.appendZero,
    this.enableDotFormatter = false,
  })  : assert(maxIntegerLength == null || maxIntegerLength > 0),
        assert(maxDecimalLength == null || maxDecimalLength >= 0);

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.isDeletingFrom(oldValue)) {
      return newValue;
    }

    /// 不满足数字的，直接返回
    if (Regs.price.allMatches(newValue.text).length <= 0) {
      return newValue;
    }

    /// 位数校验
    final components = newValue.text.split(".");
    if (components.length <= 0) {
      return newValue;
    } else if (components.length == 1 &&
        maxIntegerLength != null &&
        components[0].length > maxIntegerLength!) {
      final string = components[0].substring(0, maxIntegerLength);
      return newValue.copyWith(text: string);
    } else if (components.length == 2 && maxDecimalLength != null) {
      /// 不允许小数位
      if (maxDecimalLength! <= 0) {
        return newValue.copyWith(text: components[0]);
      }
      String decimal = components[1];
      if (decimal.length > 0) {
        final string =
            decimal.substring(0, min(maxDecimalLength!, decimal.length));
        return newValue.copyWith(text: components[0] + "." + string);
      }
      if (enableDotFormatter) {
        switch (dotFormatter) {
          case DecimalDotFormatter.delete:
            return newValue.copyWith(text: components[0]);
          case DecimalDotFormatter.appendZero:
            return newValue.copyWith(text: components[0] + "." + "0");
        }
      }
    }
    return newValue;
  }
}

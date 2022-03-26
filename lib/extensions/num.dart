import 'package:cs2go_app/models/view_model/user_model.dart';

extension NumExtension on num {
  /// 转换成平台价格。默认保留两位小数，向上进位
  String toMoney() {
    return toStringAsFixed(2);
  }

  /// 格式化为带有货币符号的字符串
  /// separator: 符号和数字直接的分隔符。
  String toMoneyAsSymbol({String separator = ''}) {
    return defaultUserModel.currencySymbol + separator + toMoney();
  }

  /// 向上保留n位小数
  String toStringAsCeilFixed(int fractionDigits) {
    final string = toString();
    final dotIndex = string.indexOf('.');

    /// 未找到直接返回
    if (dotIndex < 0) {
      String zero = '';
      int loop = fractionDigits;
      while (loop > 0) {
        zero += '0';
        loop -= 1;
      }
      return string + '.' + zero;
    }
    final fractional = string.substring(dotIndex + 1);

    /// 点在最后一位？不会出现
    // if (fractional.isEmpty) {
    //   return string + '00';
    // }
    /// 有效位不足要求的位数，直接补0
    if (fractional.length <= fractionDigits) {
      int loop = fractionDigits - fractional.length;
      String ret = string;
      while (loop > 0) {
        ret += '0';
        loop -= 1;
      }
      return ret;
    }
    final bit = fractional.substring(fractionDigits, fractionDigits + 1);

    /// 判断位大于0，进位
    if (int.parse(bit) > 0) {
      int loop = fractionDigits;
      double upper = 1.0;
      while (loop > 0) {
        upper *= 0.1;
        loop -= 1;
      }
      double origin =
          double.parse(string.substring(0, dotIndex + 1 + fractionDigits));
      return (origin + upper).toStringAsFixed(fractionDigits);
    }

    /// 小于等于0，直接截取
    return string.substring(0, dotIndex + 1 + fractionDigits);
  }
}

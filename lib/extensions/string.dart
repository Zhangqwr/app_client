import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/utils/regs.dart';

extension StringExtension on String {
  /// 删除所有的金钱标志
  String trimCurrencySymbol() {
    return replaceAll(Regs.currencyIdentifier, '');
  }

  /// 格式化为带有货币符号的字符串
  /// separator: 符号和数字直接的分隔符。
  String insertSymbolAtStart( String separator , String currency) {
    return currencySymbol(currency) + separator + this;
  }

  /// 格式化为带有货币符号的字符串
  /// separator: 符号和数字直接的分隔符。
  String insertSymbolAtEnd( String separator,String currency) {
    return this + separator + currencySymbol(currency);
  }

  /// 转换成double类型。若失败使用默认值
  double toDoubleOr(double value) {
    try {
      return double.parse(this);
    } catch (_) {
      return value;
    }
  }

  /// 转换成int类型。若失败使用默认值
  int toIntOr(int value) {
    try {
      return int.parse(this);
    } catch (_) {
      return value;
    }
  }
}

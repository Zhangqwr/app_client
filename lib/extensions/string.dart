import 'package:cs2go_app/utils/regs.dart';

extension StringExtension on String {
  /// 删除所有的金钱标志
  String trimCurrencyIdentifier() {
    return replaceAll(Regs.currencyIdentifier, '');
  }

  /// 转换成double类型。若失败使用默认值
  double toDoubleOr(double value) {
    try {
      return double.parse(this);
    } catch (_) {
      return value;
    }
  }
}

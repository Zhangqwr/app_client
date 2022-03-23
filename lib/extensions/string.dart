import 'package:cs2go_app/utils/regs.dart';

extension StringExtension on String {
  /// 删除所有的金钱标志
  String trimCurrencyIdentifier() {
    return replaceAll(Regs.currencyIdentifier, '');
  }
}

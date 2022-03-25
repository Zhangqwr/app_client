import 'package:cs2go_app/utils/regs.dart';
import 'package:flutter/services.dart';

/// 在价格前面添加币种标志
class CurrencyTextInputFormatter extends TextInputFormatter {
  final String currencyIdentifier;

  CurrencyTextInputFormatter({required this.currencyIdentifier});
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    // Log.d('format from ${oldValue.text} to ${newValue.text}');
    final text = !newValue.text.contains(Regs.currencyIdentifier) &&
            newValue.text.isNotEmpty
        ? '$currencyIdentifier${newValue.text}'
        : newValue.text;
    return newValue.copyWith(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

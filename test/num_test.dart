import 'package:cs2go_app/extensions/num.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/utils/regs.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';

void main() {
  test('进位保留两位小数', () {
    expect(0.020.toStringAsCeilFixed(2), "0.02");

    expect(0.021.toStringAsCeilFixed(2), "0.03");

    expect(0.091.toStringAsCeilFixed(2), "0.10");
  });

  test('金额格式化', () {
    expect(NumberFormat("##0.0#%").format(0.025), "2.5%");
    expect(NumberFormat("##0.0#%", "zh_CN").format(0.025), "2.5%");
    expect(NumberFormat("##0.0#%", "th_TH").format(0.025), "2.5%");

    expect("￥0.21".trimCurrencyIdentifier(), "0.21");
    expect("\$0.21".trimCurrencyIdentifier(), "0.21");
    expect("€0.21".trimCurrencyIdentifier(), "0.21");
    expect("฿0.21".trimCurrencyIdentifier(), "0.21");

    expect("￥0.21".contains(Regs.currencyIdentifier), true);
    expect("\$0.21".contains(Regs.currencyIdentifier), true);
    expect("€0.21".contains(Regs.currencyIdentifier), true);
    expect("฿0.21".contains(Regs.currencyIdentifier), true);
  });
}

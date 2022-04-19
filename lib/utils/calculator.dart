import 'dart:math';

import 'package:cs2go_app/extensions/num.dart';
import 'package:cs2go_app/models/config_store.dart';

class CalculatorResult {
  final double doubleValue;
  final String stringValue;

  CalculatorResult(this.doubleValue, this.stringValue);
}

/// 计算器
abstract class Calculator {
  /// 计算出售手续费
  static CalculatorResult calcSellFee(List<double> prices) {
    final calc = prices.reduce((value, element) => value + element) *
        ConfigStore.instance.sellRate;
    final total =
        max(ConfigStore.instance.minEarnings, calc).toStringAsCeilFixed(2);
    return CalculatorResult(double.parse(total), total);
  }

  /// 计算出售收益
  static CalculatorResult calcSellEarnings(List<double> prices) {
    final fee = calcSellFee(prices).doubleValue;
    final total = prices.reduce((value, element) => value + element);
    final earnings = max(total - fee, 0).toDouble();
    return CalculatorResult(earnings, earnings.toStringAsFixed(2));
  }

  /// 计算提现手续费
  static CalculatorResult calcWithdrawFee(double price) {
    if (price <= 0) {
      return CalculatorResult(0, '0');
    }
    final fee = max((price * ConfigStore.instance.withdrawRate),
            ConfigStore.instance.withdrawRateMinFee)
        .ceil();
    return CalculatorResult(fee.toDouble(), fee.toStringAsFixed(0));
  }
}

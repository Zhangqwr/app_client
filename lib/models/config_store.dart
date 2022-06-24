import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:intl/intl.dart';
import 'package:openapi/openapi.dart';

abstract class DefaultConfig {
  /// 最小出售费率金额
  static double minEarnings = 0.01;

  /// 出售饰品费率
  static double sellRate = 0.025;

  /// 发货期限
  static int sendDeadline = 43200;

  /// 充值的最小金额
  static double rechargeMinAmount = 10;

  /// 充值的最小金额
  static double rechargeMaxAmount = 10000;

  /// 充值的快捷选项
  static List<double> rechargeShortcuts = [10, 20, 30, 50, 100, 200];

  /// 最小提现金额
  static double withdrawMinAmount = 10;

  /// 最大提现金额
  static double withdrawMaxAmount = 100;

  /// 每日提现频率
  static int withdrawFrequency = 1;

  /// 提现手续费
  static double withdrawRate = 0.01;

  /// 提现最小手续费
  static double withdrawRateMinFee = 2;

  /// 在售最大数量
  static int maxOnSell = 200;
}

/// 后台配置
class ConfigStore {
  static final ConfigStore _instance = ConfigStore._();
  static ConfigStore get instance => _instance;

  ConfigStore._();
  List<Ratio>? _configs;

  /// 更新配置
  static Future<bool> update() async {
    try {
      final resp =
          await BaseNetWork.instance.openapi.getConfigApi().ratioConfig();
      if (resp.data!.code == 0) {
        ConfigStore.instance._configs = resp.data!.data!.toList();
        return true;
      }
    } catch (_) {
      return false;
    }
    return false;
  }

  /// 出售费率
  double get sellRate => sellRateString.toDoubleOr(DefaultConfig.sellRate);

  /// 出售费率，百分比字符串格式
  String get sellRateByPercent => NumberFormat("##0.0#%").format(sellRate);

  /// 出售费率，字符串
  String get sellRateString =>
      _configs?.firstWhere((element) => element.key == 'sell-rate').value ??
      '${DefaultConfig.sellRate}';

  /// 平台的最小收费金额。字符串
  String get minEarningsString =>
      _configs?.firstWhere((element) => element.key == 'min-earnings').value ??
      '${DefaultConfig.minEarnings}';

  /// 平台的最小收费金额。
  double get minEarnings =>
      minEarningsString.toDoubleOr(DefaultConfig.minEarnings);

  /// 卖家发货时限。字符串
  String get sendDeadlineString =>
      _configs?.firstWhere((element) => element.key == 'send-deadline').value ??
      '${DefaultConfig.minEarnings}';

  /// 卖家发货时限。小时单位
  String get sendDeadlineByHour => "${sendDeadline ~/ (60 * 60)}h";

  /// 卖家发货时限。int
  int get sendDeadline =>
      sendDeadlineString.toIntOr(DefaultConfig.sendDeadline);

  /// 充值的最小金额。
  String get rechargeMinAmountString =>
      _configs
          ?.firstWhere((element) => element.key == 'recharge-min-amount')
          .value ??
      '${DefaultConfig.rechargeMinAmount}';
  double get rechargeMinAmount =>
      rechargeMinAmountString.toDoubleOr(DefaultConfig.rechargeMinAmount);

  /// 充值的最大金额。
  String get rechargeMaxAmountString =>
      _configs
          ?.firstWhere((element) => element.key == 'recharge-max-amount')
          .value ??
      '${DefaultConfig.rechargeMaxAmount}';
  double get rechargeMaxAmount =>
      rechargeMaxAmountString.toDoubleOr(DefaultConfig.rechargeMaxAmount);

  /// 快速充值选项
  List<double> get rechargeShortcuts =>
      _configs
          ?.firstWhere((element) => element.key == 'recharge-shortcuts')
          .value
          .split(r',')
          .map((e) => e.toDoubleOr(0))
          .toList() ??
      DefaultConfig.rechargeShortcuts;

  /// 提现最小金额
  String get withdrawMinAmountString =>
      _configs
          ?.firstWhere((element) => element.key == 'withdraw-min-amount')
          .value ??
      '${DefaultConfig.withdrawMinAmount}';
  double get withdrawMinAmount =>
      withdrawMinAmountString.toDoubleOr(DefaultConfig.withdrawMinAmount);

  /// 提现最大金额
  String get withdrawMaxAmountString =>
      _configs
          ?.firstWhere((element) => element.key == 'withdraw-max-amount')
          .value ??
      '${DefaultConfig.withdrawMinAmount}';
  double get withdrawMaxAmount =>
      withdrawMaxAmountString.toDoubleOr(DefaultConfig.withdrawMinAmount);

  /// 提现频率
  String get withdrawFrequencyString =>
      _configs
          ?.firstWhere((element) => element.key == 'withdraw-frequency')
          .value ??
      '${DefaultConfig.withdrawFrequency}';
  int get withdrawFrequency =>
      withdrawFrequencyString.toIntOr(DefaultConfig.withdrawFrequency);

  /// 提现费率
  String get withdrawRateString =>
      _configs?.firstWhere((element) => element.key == 'withdraw-rate').value ??
      '${DefaultConfig.withdrawRate}';
  double get withdrawRate =>
      withdrawRateString.toDoubleOr(DefaultConfig.withdrawRate);
  String get withdrawRateByPercent =>
      NumberFormat("##0.0#%").format(withdrawRate);

  /// 提现最小收费
  String get withdrawRateMinFeeString =>
      _configs
          ?.firstWhere((element) => element.key == 'withdraw-rate-min-fee')
          .value ??
      '${DefaultConfig.withdrawRateMinFee}';
  double get withdrawRateMinFee =>
      withdrawRateMinFeeString.toDoubleOr(DefaultConfig.withdrawRateMinFee);

  /// 在售最大数量
  String get maxOnSellString =>
      _configs?.firstWhere((element) => element.key == 'max-on-sale').value ??
      '${DefaultConfig.maxOnSell}';
  int get maxOnSell => maxOnSellString.toIntOr(DefaultConfig.maxOnSell);
}

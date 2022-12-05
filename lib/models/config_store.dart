import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:intl/intl.dart';
import 'package:openapi/openapi.dart';

abstract class DefaultConfig {
  ///  安卓最新版本号
  static String androidLatestVersion = '0.0.0';

  ///  ios最新版本号
  static String iosLatestVersion = '0.0.0';

  /// 最小出售费率金额
  static double minEarnings = 0.01;

  /// 出售饰品费率
  static double sellRate = 0.025;

  /// 发货期限
  static int sendDeadline = 86400;

  /// 供应接收报价期限
  static int wantReceiveDeadline = 86400;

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
  static int withdrawFrequency = 3;

  /// 提现最晚到账天数
  static int withdrawReceiptMaxDays = 5;

  /// 提现手续费
  static double withdrawRate = 0.01;

  /// 提现最小手续费
  static double withdrawRateMinFee = 2;

  /// 在售最大数量
  static int maxOnSell = 200;

  /// 更新Steam Cookie时是否上传Store的Cookie（0/1）
  static int uploadSteamStoreCookie = 0;

  /// 购买后的多长时间后可以取消订单。单位秒，格式化为分钟显示
  static int cancelOrderDelay = 1800;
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

  /// 安卓最新版本号
  String get androidLatestVersion => getRealValue(
      'android-latest-version', DefaultConfig.androidLatestVersion);

  /// 安卓最新版本号
  String get iosLatestVersion =>
      getRealValue('ios-latest-version', DefaultConfig.iosLatestVersion);

  /// 出售费率
  double get sellRate => sellRateString.toDoubleOr(DefaultConfig.sellRate);

  /// 出售费率，百分比字符串格式
  String get sellRateByPercent => NumberFormat("##0.0#%").format(sellRate);

  /// 出售费率，字符串
  String get sellRateString =>
      getRealValue('sell-rate', DefaultConfig.sellRate);

  /// 平台的最小收费金额。字符串
  String get minEarningsString =>
      getRealValue('min-earnings', DefaultConfig.minEarnings);

  /// 平台的最小收费金额。
  double get minEarnings =>
      minEarningsString.toDoubleOr(DefaultConfig.minEarnings);

  /// 卖家发货时限。字符串
  String get sendDeadlineString =>
      getRealValue('send-deadline', DefaultConfig.sendDeadline);

  /// 卖家发货时限。小时单位
  String get sendDeadlineByHour => "${sendDeadline ~/ (60 * 60)}h";

  /// 卖家发货时限。int
  int get sendDeadline =>
      sendDeadlineString.toIntOr(DefaultConfig.sendDeadline);

  /// 供应接收报价期限。字符串
  String get wantReceiveDeadlineString =>
      getRealValue('want-receive-deadline', DefaultConfig.wantReceiveDeadline);

  /// 供应接收报价期限。小时单位
  String get wantReceiveDeadlineByHour =>
      "${wantReceiveDeadline ~/ (60 * 60)}h";

  /// 供应接收报价期限。int
  int get wantReceiveDeadline =>
      wantReceiveDeadlineString.toIntOr(DefaultConfig.wantReceiveDeadline);

  /// 充值的最小金额。
  String get rechargeMinAmountString =>
      getRealValue('recharge-min-amount', DefaultConfig.rechargeMinAmount);

  double get rechargeMinAmount =>
      rechargeMinAmountString.toDoubleOr(DefaultConfig.rechargeMinAmount);

  /// 充值的最大金额。
  String get rechargeMaxAmountString =>
      getRealValue('recharge-max-amount', DefaultConfig.rechargeMaxAmount);

  double get rechargeMaxAmount =>
      rechargeMaxAmountString.toDoubleOr(DefaultConfig.rechargeMaxAmount);

  /// 快速充值选项
  List<double> get rechargeShortcuts {
    final defaultValue = DefaultConfig.rechargeShortcuts;
    try {
      return _configs
              ?.firstWhere((element) => element.key == 'recharge-shortcuts')
              .value
              .split(r',')
              .map((e) => e.toDoubleOr(0))
              .toList() ??
          defaultValue;
    } catch (e) {
      return defaultValue;
    }
  }

  /// 提现最小金额
  String get withdrawMinAmountString =>
      getRealValue('withdraw-min-amount', DefaultConfig.withdrawMinAmount);

  double get withdrawMinAmount =>
      withdrawMinAmountString.toDoubleOr(DefaultConfig.withdrawMinAmount);

  /// 提现最大金额
  String get withdrawMaxAmountString =>
      getRealValue('withdraw-max-amount', DefaultConfig.withdrawMaxAmount);

  double get withdrawMaxAmount =>
      withdrawMaxAmountString.toDoubleOr(DefaultConfig.withdrawMaxAmount);

  /// 单日提现频率
  String get withdrawFrequencyString =>
      getRealValue('withdraw-frequency', DefaultConfig.withdrawFrequency);

  int get withdrawFrequency =>
      withdrawFrequencyString.toIntOr(DefaultConfig.withdrawFrequency);

  /// 提现到账最大天数
  String get withdrawReceiptMaxDaysString => getRealValue(
      'withdraw-receipt-max-days', DefaultConfig.withdrawReceiptMaxDays);

  int get withdrawReceiptMaxDays => withdrawReceiptMaxDaysString
      .toIntOr(DefaultConfig.withdrawReceiptMaxDays);

  /// 提现费率
  String get withdrawRateString =>
      getRealValue('withdraw-rate', DefaultConfig.withdrawRate);

  double get withdrawRate =>
      withdrawRateString.toDoubleOr(DefaultConfig.withdrawRate);

  String get withdrawRateByPercent =>
      NumberFormat("##0.0#%").format(withdrawRate);

  /// 提现最小收费
  String get withdrawRateMinFeeString =>
      getRealValue('withdraw-rate-min-fee', DefaultConfig.withdrawRateMinFee);

  double get withdrawRateMinFee =>
      withdrawRateMinFeeString.toDoubleOr(DefaultConfig.withdrawRateMinFee);

  /// 在售最大数量
  String get maxOnSellString =>
      getRealValue('max-on-sale', DefaultConfig.maxOnSell);

  int get maxOnSell => maxOnSellString.toIntOr(DefaultConfig.maxOnSell);

  /// 更新Steam Cookie时是否上传Store的Cookie
  bool get uploadSteamStoreCookie {
    final value = getRealValue(
        'upload-steam-store-cookie', DefaultConfig.uploadSteamStoreCookie);
    return value == '1';
  }

  String get cancelOrderDelay =>
      getRealValue("cancel-order-delay", DefaultConfig.cancelOrderDelay);
  int get cancelOrderDelayByNumber =>
      cancelOrderDelay.toIntOr(DefaultConfig.cancelOrderDelay);
  int get cancelOrderDelayByMinutes => cancelOrderDelayByNumber ~/ 60;

  String getRealValue(String key, dynamic defaultValue) {
    try {
      return _configs?.firstWhere((element) => element.key == key).value ??
          '$defaultValue';
    } catch (e) {
      return '$defaultValue';
    }
  }
}

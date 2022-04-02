import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:intl/intl.dart';
import 'package:openapi/openapi.dart';

abstract class DefaultConfig {
  /// 最小出售费率金额
  static double minEarnings = 0.01;

  /// 出售饰品费率
  static double sellRate = 0.025;

  /// 发货期限
  static int sendDeadline = 43200;
}

/// 后台配置
class ConfigStore {
  static final ConfigStore _instance = ConfigStore._();
  static ConfigStore get instance => _instance;

  ConfigStore._();
  List<Ratio>? _configs;

  /// 更新配置
  static Future<bool> update() async {
    final resp =
        await BaseNetWork.instance.openapi.getConfigApi().ratioConfig();
    if (resp.isSuccess && resp.data!.code == 0) {
      ConfigStore.instance._configs = resp.data!.data!.toList();
      return true;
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
}

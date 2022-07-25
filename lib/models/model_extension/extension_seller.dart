import 'package:cs2go_app/generated/l10n.dart';
import 'package:openapi/openapi.dart';

/*
扩展对Seller的有效性检查
*/
extension EffectiveCheck on Seller {
  // 共售出件数
  String get showSellTotalNum {
    int totalNum = totalSold ?? 0;
    if (totalNum == 0) {
      return '-';
    }
    return totalNum.toString();
  }

  // 展示7天发货成功率
  String get showDeliverySuccessRateSevenDays {
    return calculationShowPercent(weekFailed, weekSend);
  }

  // 展示30天发货成功率
  String get showDeliverySuccessRateThirtyDays {
    return calculationShowPercent(monthFailed, monthSend);
  }

  // 展示7天平均发货时间
  String get showDeliveryTimeSevenDays {
    return formatMinuteTime(weekDelayMinute);
  }

  // 展示30天平均发货时间
  String get showDeliveryTimeThirtyDays {
    return formatMinuteTime(monthDelayMinute);
  }

  // 统一处理发货成功率问题
  String calculationShowPercent(int? molecule, int? denominator) {
    // 失败率
    final percent = getPercentage(molecule, denominator);
    if (percent == null || percent > 1) {
      return '-';
    }
    double percentage = (1 - percent) * 100;
    return '${percentage.toStringAsFixed(1)}%';
  }

  /*
  获取比例
  molecule 分子
  denominator 分母
   */
  double? getPercentage(int? molecule, int? denominator) {
    if (molecule == null ||
        molecule < 0 ||
        denominator == null ||
        denominator <= 0) {
      return null;
    }
    double percentage = (molecule / denominator);
    return percentage;
  }

  /// 格式化分钟的显示
  /// 分钟数
  String formatMinuteTime(int? minute) {
    if (minute == null || minute <= 0) {
      return '-';
    }
    if (minute < 60) {
      return '$minute${S.current.timeUnitMinute}';
    } else {
      double hour = minute / 60;
      String result = '';
      if (hour == hour.toInt()) {
        result = '${hour.toInt()}';
      } else {
        result = '${hour.toStringAsFixed(1)}';
      }
      result += S.current.timeUnitHour;
      return result;
    }
  }
}

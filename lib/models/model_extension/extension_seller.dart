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
    if (weekDelayMinute == null || weekDelayMinute == 0) {
      return '-';
    }
    return '$weekDelayMinute分钟';
  }

  // 展示30天平均发货时间
  String get showDeliveryTimeThirtyDays {
    if (monthDelayMinute == null || monthDelayMinute == 0) {
      return '-';
    }
    return '$monthDelayMinute分钟';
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
}

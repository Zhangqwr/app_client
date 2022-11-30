import 'package:cs2go_app/generated/l10n.dart';
import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';

extension Format on DateTime {
  String get formattedByYYYYMMDD {
    return DateFormat('yyyy-MM-dd').format(toLocal());
  }

  String get formattedByYYYYMMDDHHMM {
    return DateFormat('yyyy-MM-dd HH:mm').format(toLocal());
  }

  String get formattedByYYYYMMDDHHMMSS {
    return DateFormat('yyyy-MM-dd HH:mm:ss').format(toLocal());
  }

  String get formattedDotByYYYYMDDHHMMSS {
    return DateFormat('yyyy.MM.dd HH:mm:ss').format(toLocal());
  }

  String get formattedDotByYYYYMDDHHMM {
    return DateFormat('yyyy.MM.dd HH:mm').format(toLocal());
  }

  /// 格式化时间间隔显示（x 分钟前、x 小时前、x 天前、最低显示1 分钟前）
  /// startDate 目标时间
  String? get formatDateRangeShow {
    final endDate = DateTime.now();
    String showStr = '';
    // 相差天数
    int days = endDate.difference(this).inDays;
    // 相差小时
    int hours = endDate.difference(this).inHours;
    // 相差分钟
    int minutes = endDate.difference(this).inMinutes;
    if (days >= 1) {
      showStr = S.current.agoDays(days);
      if (days > 365) {
        int years = days ~/ 365;
        showStr = S.current.agoYears(years);
      }
    } else if (hours >= 1) {
      showStr = S.current.agoHours(hours);
    } else if (minutes >= 1) {
      showStr = S.current.agoMinutes(minutes);
    } else {
      showStr = S.current.agoMinutes(1);
    }
    return showStr;
  }

  /// 区分今天、昨日、将来的 年-月-日
  String? get pastTimeRangeShow {
    final endDate = DateTime.now();
    String showTime = '';

    // 相差小时
    int hours = endDate.difference(this).inHours;

    if (hours <= 12) {
      showTime = S.current.today;
    } else if (hours <= 24) {
      showTime = S.current.yesterday;
    } else {
      showTime = this.formattedByYYYYMMDD;
    }
    return showTime;
  }
}

extension L on Locale {}

import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

/*
  扩展对Wanted的有效性检查
*/
extension EffectiveCheck on Wanted {
  // 求购状态的显示内容
  TextSpan get statusShowTextSpan {
    // 状态（1：有效；2：无效；3：待完成；4：完成；5：已取消；）
    switch (status) {
      case 2:
        return TextSpan(
          text: S.current.invalidWant,
          style: const TextStyle(color: AppColors.alarmRed),
        );
      case 4:
        return TextSpan(
          text: S.current.wantSuc,
          style: const TextStyle(color: AppColors.okGreen),
        );
      case 5:
        return TextSpan(
          text: S.current.terminationWant,
          style: const TextStyle(color: AppColors.alarmRed),
        );
      default:
        return TextSpan(
          text: S.current.wanting,
          style: const TextStyle(color: AppColors.color666),
        );
    }
  }

  // 单独返回求购状态的文本（当前用于打点上报）
  String get statusTagText {
    // 状态（1：有效；2：无效；3：待完成；4：完成；5：已取消；）
    switch (status) {
      case 2:
        return '无效求购';
      case 4:
        return '求购成功';
      case 5:
        return '终止求购';
      default:
        return '正在求购';
    }
  }

  // 求购数量的显示内容
  List<TextSpan> get wantNumTextSpan {
    List<TextSpan> result = [];
    // 状态（1：有效；2：无效；3：待完成；4：完成；5：已取消；）
    switch (status) {
      // 只有正在求购的才高亮显示
      case 1:
        result.add(TextSpan(
          text: "$finishNum",
          style: const TextStyle(color: AppColors.primaryYellow),
        ));
        break;
      default:
        result.add(TextSpan(
          text: "$finishNum",
        ));
    }
    result.add(TextSpan(
      text: "/$totalNum",
    ));
    return result;
  }

  // 最高价格展示字符串
  String get showMaxWantedPrice {
    String result = '${S.current.currentHighest}：';
    final price =
    item?.localMaxWantedPrice.toStringAsFixed(2).insertSymbolAtStart('', item?.currency! );
    result += price ?? '--';
    result += price ?? '--';
    return result;
  }
}

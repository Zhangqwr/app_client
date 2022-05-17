import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:flutter/material.dart';
/*
处理饰品卡片显示相关的配置
 */

/*
获取饰品类别所对应的显示颜色
showStr 没有带#号的颜色
 */
Color showCategoryStrColor(String? showStr) {
  if (showStr == null) {
    return Colors.transparent;
  }

  Color resultColor = Colors.transparent;

  try {
    resultColor = AppColors.fromHex('' + showStr);
  } catch (e) {
    Log.d('颜色生成错误');
  }

  return resultColor;
}

/*
获取饰品品质所对应的显示颜色
showStr 没有带#号的颜色
 */
String? showRarityStrColor(String? showStr) {
  if (showStr == null) {
    return null;
  }

  return '#' + showStr;
}

/*
获取饰品磨损度（外观）所对应的显示颜色
hashName 物品名称
exteriorColor 颜色值
 */
Color? showAbrasionColor(String? hashName, String? exteriorColor) {
  if (hashName == null || exteriorColor == null) {
    return null;
  }

  Color? resultColor;
  try {
    Color? color = AppColors.fromHex(exteriorColor);
    resultColor = color;
  } catch (e) {
    // 转换出错
  }

  return resultColor;
}

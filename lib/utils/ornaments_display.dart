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
weapon 武器名称，null代表不是武器
 */
Color? showAbrasionColor(String? hashName, String? weapon) {
  if (hashName == null || weapon == null) {
    return null;
  }

  Color resultColor = Colors.transparent;

  // weapon有值代表是武器，比对上对应的字段，正常解析；比对不上，代表无涂装

  /*
    '略有磨损'  '(Minimal Wear)'
    '久经沙场'  '(Field-Tested)'
    '破损不堪'  '(Well-Worn)'
    '战痕累累'  '(Battle-Scarred)'
    '崭新出厂'  '(Factory New)'
    '无涂装'
  */

  // 崭新出厂
  if (hashName.endsWith('(Factory New)')) {
    resultColor = const Color(0xFF008000);
  }
  // 略有磨损
  else if (hashName.endsWith('(Minimal Wear)')) {
    resultColor = const Color(0xFF5DB85C);
  }
  // 久经沙场
  else if (hashName.endsWith('(Field-Tested)')) {
    resultColor = const Color(0xFFF1AD4E);
  }
  // 破损不堪
  else if (hashName.endsWith('(Well-Worn)')) {
    resultColor = const Color(0xFFC43F0F);
  }
  // 战痕累累
  else if (hashName.endsWith('(Battle-Scarred)')) {
    resultColor = const Color(0xFF9A3A38);
  }
  // 无涂装
  else {
    resultColor = AppColors.color333;
  }

  return resultColor;
}

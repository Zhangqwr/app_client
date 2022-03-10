import 'package:cs2go_app/constants/colors.dart';
import 'package:flutter/material.dart';
/*
处理饰品卡片显示相关的配置
 */

/*
获取饰品类别所对应的显示颜色
showStr 类别对应的文字（普通、StatTrak™、纪念品、★、★ StatTrak™）
 */
Color showCategoryStrColor(String? showStr) {
  if (showStr == null) {
    return Colors.transparent;
  }

  if (showStr == 'StatTrak™') {
    return AppColors.fromHex('#CF6A32');
  } else if (showStr == '纪念品') {
    return AppColors.fromHex('#FFD802');
  } else if (showStr == '★') {
    return AppColors.fromHex('#8650AC');
  } else if (showStr == '★ StatTrak™') {
    return AppColors.fromHex('#8650AC');
  } else {
    return AppColors.fromHex('#FFFFFF');
  }
}

/*
获取饰品磨损度（外观）所对应的显示颜色
showStr 磨损度对应的文字（崭新出厂、略有磨损、久经沙场、破损不堪、战痕累累）
 */
Color showAbrasionStrColor(String? showStr) {
  if (showStr == null) {
    return Colors.transparent;
  }

  if (showStr == '略有磨损') {
    return AppColors.fromHex('#5DB85C');
  } else if (showStr == '久经沙场') {
    return AppColors.fromHex('#F1AD4E');
  } else if (showStr == '破损不堪') {
    return AppColors.fromHex('#C43F0F');
  } else if (showStr == '战痕累累') {
    return AppColors.fromHex('#9A3A38');
  } else if (showStr == '无涂装') {
    return AppColors.fromHex('#333333');
  } else {
    // 崭新出厂、没有比对上都显示崭新出厂的样式
    return AppColors.fromHex('#008000');
  }
}

/*
获取饰品品质所对应的显示颜色
showStr 品质对应的文字（违禁、隐秘等）
 */
String? showRarityStrColor(String? showStr) {
  if (showStr == null) {
    return null;
  }

  if (showStr == '违禁') {
    return '#E4AE39';
  } else if (showStr == '隐秘' || showStr == '非凡') {
    return '#EB4B4C';
  } else if (showStr == '保密' || showStr == '奇异') {
    return '#D32CE6';
  } else if (showStr == '受限' || showStr == '卓越') {
    return '#8847FF';
  } else if (showStr == '军规级' || showStr == '高级') {
    return '#4C69FF';
  } else if (showStr == '工业级') {
    return '#5F98D9';
  } else if (showStr == '消费级' || showStr == '普通级') {
    return '#B0C4D9';
  } else {
    return null;
  }
}

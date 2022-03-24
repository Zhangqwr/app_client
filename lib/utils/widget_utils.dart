import 'package:cs2go_app/constants/colors.dart';
import 'package:flutter/material.dart';

/// 获取通用渐变背景
Gradient? getCommonGradient() {
  return const LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      AppColors.primaryYellow,
      Colors.blue,
      AppColors.primaryAuxiliaryYellow,
    ],
  );
}

/// 获取通用渐变背景Decoration
Decoration? getCommonGradientDecoration() {
  return BoxDecoration(
    gradient: getCommonGradient(),
  );
}

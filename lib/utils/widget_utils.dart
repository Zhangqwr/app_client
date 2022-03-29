import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';

const Gradient primaryGradient = LinearGradient(
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
  colors: [
    AppColors.primaryYellow,
    AppColors.primaryAuxiliaryYellow,
  ],
);

/// 获取通用渐变背景
Gradient? getCommonGradient() {
  return primaryGradient;
}

/// 获取通用渐变背景Decoration
Decoration? getCommonGradientDecoration() {
  return BoxDecoration(
    gradient: getCommonGradient(),
  );
}

/// 获取首页的渐变背景
Widget getHomePageBackground() {
  return Container(
    height: 250,
    decoration: BoxDecoration(
        image: DecorationImage(
      fit: BoxFit.fill,
      image: Assets.images.homeGradientBackground,
    )),
  );
}

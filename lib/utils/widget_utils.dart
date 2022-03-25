import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// 获取通用渐变背景
Gradient? getCommonGradient() {
  return const LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      AppColors.primaryYellow,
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

/// 获取首页的渐变背景
Widget getHomePageBackground() {
  return SizedBox(
    height: 250,
    child: Image(
      fit: BoxFit.cover,
      image: Assets.images.homeGradientBackground,
    ),
  );
}

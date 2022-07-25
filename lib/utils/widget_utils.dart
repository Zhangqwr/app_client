import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:flutter/material.dart';

/// 渐变色（从左到右，由深变浅）
const Gradient primaryGradient = LinearGradient(
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
  colors: [
    AppColors.primaryYellow,
    AppColors.primaryAuxiliaryYellow,
  ],
);

/// 渐变色（从下到上，由深变浅）
const Gradient primaryVerticalGradient = LinearGradient(
  begin: Alignment.bottomCenter,
  end: Alignment.topCenter,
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
        image: Assets.images.homeGradientBackground.toImageProvider,
      ),
    ),
  );
}

/// 获取价格展示组件
/// price 价格
Widget getPriceShowWidget(num? price, String currency) {
  return RichText(
    text: TextSpan(
      style: TextStyle(
        fontSize: 22.customFit,
        fontWeight: fontWeightBold,
        letterSpacing: -0.5,
        color: AppColors.primaryYellow,
      ),
      children: [
        TextSpan(
            text: currency.toCurrencySymbol(),
            style: TextStyle(
                letterSpacing: 4.0.customFit, fontFamily: 'DINCPrice')),
        TextSpan(
          text: '${price ?? 0}',
          style: TextStyle(
              fontSize: 32.customFit,
              fontWeight: fontWeightBold,
              fontFamily: 'DINCPrice',
              letterSpacing: 0.3),
        ),
      ],
    ),
  );
}

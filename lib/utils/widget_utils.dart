import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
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

String currencySymbol(String currency){
  if(currency =='thb'){
    return "฿";
  }
  if(currency =='cny'){
    return "￥";
  }
  if(currency =='usd'){
    return "\$";
  }
  return "฿";
}

/// 获取价格展示组件
/// price 价格
Widget getPriceShowWidget(num? price,String currency) {
  return RichText(
    text: TextSpan(
      style: const TextStyle(
          fontSize: 13,
          fontWeight: fontWeightBold,
          letterSpacing: -0.5,
          color: AppColors.primaryYellow),
      children: [
        TextSpan(
          text: currencySymbol(currency) + ' ',
        ),
        TextSpan(
          text: '${price ?? 0}',
          style: const TextStyle(fontSize: 14, fontWeight: fontWeightBold),
        ),
      ],
    ),
  );
}

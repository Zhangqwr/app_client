import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/getPriceShow.dart';
import 'package:flutter/material.dart';

/// 饰品相关的各个小组件
mixin AccessoryBuilder {
  /// 磨损度描述
  Text buildAbrasionText({
    required String text,
    required Color textColor,
    double textFontSize = 9,
  }) {
    return Text(
      text,
      softWrap: false,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(fontSize: textFontSize, color: textColor),
    );
  }

  /// 名称
  Widget buildNameText({required String text}) {
    return Text(
      text,
      softWrap: false,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: AppColors.color333,
        fontSize: 28.customFit,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  /// 粗体价格
  Widget buildBoldPriceText({required num? text, required String currency}) {
    return GetPriceShowWidget(price: text, currency: currency);

    // return RichText(
    //   text: TextSpan(
    //     text: currency.toCurrencySymbol(),
    //     style: TextStyle(
    //       color: AppColors.primaryYellow,
    //       fontSize: 18.customFit,
    //       fontWeight: FontWeight.bold,
    //     ),
    //     children: [
    //       TextSpan(
    //         text: text,
    //         style: TextStyle(
    //           fontSize: 28.customFit,
    //         ),
    //       ),
    //     ],
    //   ),
    // );
  }
}

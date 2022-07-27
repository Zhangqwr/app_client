import 'package:cs2go_app/constants/colors.dart';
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
  Widget buildNameText({required String text, required double opacity}) {
    return Text(
      text,
      softWrap: false,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: Colors.black.withOpacity(opacity),
        fontSize: 26.customFit,
        height: 1.1,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  /// 粗体价格
  Widget buildBoldPriceText(
      {required num? text, required String currency, required double opacity}) {
    return Opacity(
      opacity: opacity,
      child: GetPriceShowWidget(price: text, currency: currency),
    );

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

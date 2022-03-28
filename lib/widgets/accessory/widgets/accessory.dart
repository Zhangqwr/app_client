import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:flutter/material.dart';

/// 饰品相关的各个小组件
mixin AccessoryBuilder {
  /// 磨损度描述
  Text buildAbrasionText({required String text, required Color textColor}) {
    return Text(
      text,
      softWrap: false,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(fontSize: 7, color: textColor),
    );
  }

  /// 名称
  Widget buildNameText({required String text}) {
    return Text(
      text,
      softWrap: false,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(
        color: Color(0xFF14191E),
        fontSize: 12.0,
        height: 2.0,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  /// 粗体价格
  Widget buildBoldPriceText({required String text}) {
    return RichText(
      text: TextSpan(
        text: defaultUserModel.currencySymbol,
        style: const TextStyle(
          color: Color(0xFF14191E),
          fontSize: 10.0,
          fontWeight: FontWeight.bold,
        ),
        children: [
          TextSpan(
            text: text,
            style: const TextStyle(
              color: Color(0xFF14191E),
              fontSize: 14.0,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

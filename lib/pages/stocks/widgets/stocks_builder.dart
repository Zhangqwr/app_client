import 'package:cs2go_app/constants/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

mixin StocksBuilder {
  /// 创建高亮状态的文字样式
  TextStyle buildHighlightTextStyle() {
    return TextStyle(fontSize: 13, color: Color(0xFFFFBB34));
  }

  ElevatedButton buildConfirmButton(
      {required String text, VoidCallback? onPressed}) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Text(text),
      style: ButtonStyle(
        foregroundColor: MaterialStateProperty.all(AppColors.primaryBtnText),
        backgroundColor: MaterialStateProperty.all(Color(0xFFFFBB34)),
        padding: MaterialStateProperty.all(
            EdgeInsets.symmetric(horizontal: 25, vertical: 5)),
      ),
    );
  }
}

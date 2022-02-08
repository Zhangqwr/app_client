import 'package:cs2go_app/constants/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

mixin StocksBuilder {
  /// 创建高亮状态的文字样式
  TextStyle buildHighlightTextStyle() {
    return TextStyle(fontSize: 13, color: AppColors.primaryYellow);
  }

  ElevatedButton buildConfirmButton(
      {required String text,
      VoidCallback? onPressed,
      EdgeInsetsGeometry? padding}) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(fontSize: 13),
      ),
      style: ButtonStyle(
        foregroundColor: MaterialStateProperty.all(AppColors.primaryBtnText),
        backgroundColor: MaterialStateProperty.all(AppColors.primaryYellow),
        padding: MaterialStateProperty.all(
            padding ?? EdgeInsets.symmetric(horizontal: 25, vertical: 5)),
      ),
    );
  }

  ElevatedButton buildCancelButton(
      {required String text,
      VoidCallback? onPressed,
      EdgeInsetsGeometry? padding}) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(fontSize: 13),
      ),
      style: ButtonStyle(
        foregroundColor: MaterialStateProperty.all(Color(0xFF64696E)),
        backgroundColor: MaterialStateProperty.all(Color(0xFFF1F2F2)),
        padding: MaterialStateProperty.all(
            padding ?? EdgeInsets.symmetric(horizontal: 25, vertical: 5)),
      ),
    );
  }
}

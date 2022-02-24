import 'package:cs2go_app/constants/colors.dart';
import 'package:flutter/material.dart';

// 自定义按钮组件(普通文字按钮)
class BtnCustomWidget extends StatelessWidget {
  final EdgeInsetsGeometry? padding;
  final double? minWidth;
  final double? height;
  final VoidCallback? onPressed;
  final String title;
  final Color? titleColor;
  final double? titleSize;
  final FontWeight? titleFontWeight;

  const BtnCustomWidget({
    Key? key,
    required this.title,
    this.padding,
    this.minWidth,
    this.height,
    this.onPressed,
    this.titleColor = Colors.black,
    this.titleSize = 12,
    this.titleFontWeight,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: onPressed,
        child: Container(
          alignment: Alignment.center,
          padding: padding,
          decoration: BoxDecoration(
            // border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(3),
            color: AppColors.primaryYellow,
            // color: Colors.red
          ),
          child: Text(
            title,
            style: TextStyle(
              fontSize: titleSize,
              color: titleColor,
              fontWeight: titleFontWeight,
            ),
          ),
        ));
  }
}

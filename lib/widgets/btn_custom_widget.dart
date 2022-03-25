import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/utils/widget_utils.dart';
import 'package:flutter/material.dart';

// 自定义按钮组件(普通文字按钮)
class BtnCustomWidget extends StatelessWidget {
  final Color? backgroundColor;
  final EdgeInsetsGeometry? padding;
  final double? minWidth;
  final double? minHeight;
  final double? height;
  final VoidCallback? onPressed;
  final String title;
  final Color? titleColor;
  final double? titleSize;
  final FontWeight? titleFontWeight;
  final double radius;
  final Color borderColor;
  final double borderWidth;

  const BtnCustomWidget(
      {Key? key,
      required this.title,
      this.backgroundColor,
      this.padding,
      this.minWidth,
      this.minHeight,
      this.height,
      this.onPressed,
      this.titleColor = Colors.black,
      this.titleSize = 12,
      this.titleFontWeight,
      this.radius = 3,
      this.borderColor = Colors.transparent,
      this.borderWidth = 1})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: onPressed,
        child: Container(
          constraints: BoxConstraints(
            minWidth: minWidth ?? 0,
            minHeight: minHeight ?? 0,
          ),
          alignment: Alignment.center,
          padding: padding,
          decoration: BoxDecoration(
            border: Border.all(color: borderColor, width: borderWidth),
            borderRadius: BorderRadius.circular(radius),
            gradient: backgroundColor == null ? getCommonGradient() : null,
            color: backgroundColor,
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

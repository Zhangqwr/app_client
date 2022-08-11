import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/utils/widget_utils.dart';
import 'package:flutter/material.dart';

// 自定义按钮组件(普通文字按钮)
class BtnCustomWidget extends StatelessWidget {
  final Color? backgroundColor; // 默认背景色
  final Color? disableColor; // 不可用时的背景色
  final EdgeInsetsGeometry? padding;
  final double? minWidth;
  final double? minHeight;
  final double? height;
  final VoidCallback? onPressed; // 如果为空，相当于按钮的禁用状态
  final String title;
  final Color? titleColor;
  final Color? titleDisableColor;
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
      this.borderWidth = 1,
      this.disableColor,
      this.titleDisableColor})
      : super(key: key);

  // 默认按钮背景（主题色渐变）
  Gradient? get showGradient {
    Gradient? gradient;
    if (onPressed != null) {
      // 如果主动设置了颜色，就不展示渐变背景了
      gradient = backgroundColor == null ? getCommonGradient() : null;
    }
    return gradient;
  }

  // 展示的背景色
  Color? get showBackGroundColor {
    if (onPressed != null) {
      return backgroundColor;
    } else {
      return disableColor ?? AppColors.disableColor;
    }
  }

  // 展示的文字颜色
  Color? get showTitleColor {
    if (onPressed != null) {
      return titleColor;
    } else {
      return titleDisableColor ?? AppColors.color999;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: onPressed,
        child: Container(
          constraints: BoxConstraints(
            minWidth: minWidth ?? 0,
            minHeight: height ?? minHeight ?? 0,
            maxHeight: height ?? double.infinity,
          ),
          alignment: Alignment.center,
          padding: padding,
          decoration: BoxDecoration(
            border: Border.all(color: borderColor, width: borderWidth),
            borderRadius: BorderRadius.circular(radius),
            gradient: showGradient,
            color: showBackGroundColor,
            // color: Colors.red
          ),
          child: Text(
            title,
            style: TextStyle(
              fontSize: titleSize,
              color: showTitleColor,
              fontWeight: titleFontWeight,
              decoration: TextDecoration.none,
            ),
          ),
        ));
  }
}

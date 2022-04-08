import 'package:flutter/material.dart';

/*
自定义手势识别（有需求可以自行添加对应的参数）
* 空白区域也可以响应点击
 */
class CustomGestureDetector extends GestureDetector {
  CustomGestureDetector({
    Key? key,
    Widget? child,
    GestureTapCallback? onTap,
  }) : super(
            key: key,
            behavior: HitTestBehavior.opaque, // 空白区域也可以响应点击
            child: child,
            onTap: onTap);
}

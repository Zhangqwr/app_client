/*
圆角阴影工具类
 */

import 'package:flutter/material.dart';

/// 给widget添加圆角并且加上浅灰色的阴影
/// borderRadius 圆角
/// child 子widget
Widget nestCircleGreyShadow(
    {required double borderRadius, required Widget child}) {
  final boxShadow = [
    BoxShadow(
      blurRadius: 10, //阴影范围
      spreadRadius: 0.1, //阴影浓度
      color: Colors.grey.withOpacity(0.2), //阴影颜色
    ),
  ];
  return nestRadiusShadow(
      borderRadius: borderRadius, boxShadow: boxShadow, child: child);
}

/// 给widget添加圆角并且加上阴影
/// borderRadius 圆角
/// boxShadow 阴影
/// child 子widget
Widget nestRadiusShadow(
    {required double borderRadius,
    required List<BoxShadow>? boxShadow,
    required Widget child}) {
  // 负责显示圆角、阴影
  Widget widget = Container(
    decoration: BoxDecoration(
      boxShadow: boxShadow,
      borderRadius: BorderRadius.circular(borderRadius),
    ),
    // 负责裁剪子widget
    child: ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: child,
    ),
  );
  return widget;
}

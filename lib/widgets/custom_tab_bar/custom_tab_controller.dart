import 'package:flutter/material.dart';

// 自定义TabController，可以自定义是否可以切换
class CustomTabController extends TabController {
  // 控制是否可以点击切换
  bool enableSwitch = true;
  CustomTabController(
      {int initialIndex = 0,
      Duration? animationDuration,
      required int length,
      required TickerProvider vsync})
      : super(initialIndex: initialIndex, length: length, vsync: vsync);

  // 重写切换方法（自定义控制切换过程）
  @override
  void animateTo(int value, { Duration? duration, Curve curve = Curves.ease }) {
    if (enableSwitch) {
      super.animateTo(value, duration: duration, curve: curve);
    }
  }
}

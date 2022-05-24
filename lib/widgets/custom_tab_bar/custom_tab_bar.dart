import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'custom_tab_indicator.dart';

/*
自定义TabBar样式
提供默认的指示器样式和标签样色
非必要不设置indicator相关属性
如果TabBar高度不一致，造成指示条位置有偏移
indicator: CustomUnderlineTabIndicator(
              insets: const EdgeInsets.only(bottom: [自定义高度]))
*/
class CustomTabBar extends TabBar {
  CustomTabBar({
    Key? key,
    required List<Widget> tabs,
    TabController? controller,
    bool isScrollable = false,
    EdgeInsetsGeometry? padding,
    Color? indicatorColor,
    bool automaticIndicatorColorAdjustment = true,
    double indicatorWeight = 0.0,
    EdgeInsetsGeometry indicatorPadding = EdgeInsets.zero,
    Decoration? indicator,
    TabBarIndicatorSize indicatorSize = TabBarIndicatorSize.label,
    Color? labelColor,
    TextStyle? labelStyle,
    EdgeInsetsGeometry? labelPadding,
    Color? unselectedLabelColor,
    TextStyle? unselectedLabelStyle,
    DragStartBehavior dragStartBehavior = DragStartBehavior.start,
    MaterialStateProperty<Color?>? overlayColor,
    MouseCursor? mouseCursor,
    bool? enableFeedback,
    ValueChanged<int>? onTap,
    ScrollPhysics? physics,
  }) : super(
          key: key,
          tabs: tabs,
          controller: controller,
          isScrollable: isScrollable,
          padding: padding,
          // indicatorColor: indicatorColor,
          automaticIndicatorColorAdjustment: automaticIndicatorColorAdjustment,
          indicatorWeight: indicatorWeight,
          indicatorPadding: indicatorPadding,
          indicator: indicator ??
              const CustomUnderlineTabIndicator(
                  insets: EdgeInsets.only(bottom: 18)),
          indicatorSize: indicatorSize,
          labelColor: labelColor ?? AppColors.fromHex("#000000"),
          labelStyle: labelStyle ??
              TextStyle(fontSize: 28.customFit, fontWeight: fontWeightBold),
          labelPadding: labelPadding,
          unselectedLabelColor: unselectedLabelColor != null
              ? labelColor
              : AppColors.fromHex("#64696E"),
          unselectedLabelStyle: unselectedLabelStyle ??
              TextStyle(fontSize: 26.customFit, fontWeight: fontWeightMedium),
          dragStartBehavior: dragStartBehavior,
          overlayColor: overlayColor,
          mouseCursor: mouseCursor,
          enableFeedback: enableFeedback,
          onTap: onTap,
          physics: physics,
        );
}

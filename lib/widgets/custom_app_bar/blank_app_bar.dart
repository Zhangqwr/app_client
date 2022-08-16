import 'package:cs2go_app/utils/screen.dart';
import 'package:flutter/material.dart';

/// 自定义空白的AppBar
/// 返回按钮可以隐藏
/// title范围可以是全部的导航栏（出去状态栏）
/// 主要用于需要自定义的AppBar，使用这个可以兼容系统对状态栏颜色的默认处理
class BlankAppBar extends AppBar {
  // 如果需要用到单独的AppBar属性，需要自行在参数列表中添加，然后再super方法中设置
  BlankAppBar({
    Key? key,
    required BuildContext context,
    Widget? leading,
    Widget? child,
    double elevation = 0, // 隐藏AppBar底部的阴影
    bool? horizontalFull, // 横向充满（移除标题两侧间距，如果没有返回按钮，那么title大小跟屏幕一样宽）
    Color? backgroundColor,
  }) : super(
          key: key,
          elevation: elevation,
          title: Container(
            width: double.infinity,
            height: navBarHeight(context),
            child: child,
          ),
          titleSpacing: horizontalFull == true ? 0 : null,
          leading: leading,
          automaticallyImplyLeading: leading != null,
          // 设置为false才可以隐藏返回按钮
          backgroundColor: backgroundColor,
        );
}

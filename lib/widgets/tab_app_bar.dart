import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:flutter/material.dart';

import 'custom_tab_bar/custom_tab_bar.dart';
import 'custom_tab_bar/custom_tab_indicator.dart';

/// 自定义带TabBar的AppBar
class TabAppBar extends AppBar {
  // 如果需要用到单独的AppBar属性，需要自行在参数列表中添加，然后再super方法中设置
  TabAppBar({
    Key? key,
    required BuildContext context,
    List<String>? tabs, // 标题栏
    TabController? tabController, // 标题栏对应的控制器
    EdgeInsetsGeometry? padding,
    Widget? leading,
    List<Widget>? actions,
    double elevation = 0, // 隐藏AppBar底部的阴影
  }) : super(
          key: key,
          elevation: elevation,
          title: tabs != null && tabs.isNotEmpty
              ? SizedBox(
                  width: double.infinity, // TabBar内容少时，保持左对齐
                  child: CustomTabBar(
                    padding: padding,
                    labelStyle: const TextStyle(
                      fontSize: 15,
                      fontWeight: fontWeightSemiBold,
                      color: Colors.black,
                    ),
                    indicator: const CustomUnderlineTabIndicator(
                      insets: EdgeInsets.only(bottom: 17),
                      labelPadding: EdgeInsets.only(
                        right: 20,
                      ),
                    ),
                    unselectedLabelStyle: const TextStyle(
                      fontSize: 14,
                      color: AppColors.color333,
                    ),
                    labelPadding: const EdgeInsets.only(
                      right: 20,
                    ),
                    isScrollable: true,
                    controller: tabController,
                    tabs: tabs.map((e) => Tab(text: e)).toList(),
                  ),
                )
              : const Text(''),
          titleSpacing: 0,
          leading: leading,
          actions: actions,
        );
}

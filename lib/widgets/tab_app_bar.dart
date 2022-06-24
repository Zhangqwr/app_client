import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/custom_tab_bar/custom_tab_header_indicator.dart';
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
                    indicator: const CustomHeaderUnderlineTabIndicator(
                      insets: EdgeInsets.only(bottom: 1),
                      labelPadding: EdgeInsets.only(
                        right: 20,
                      ),
                      indicatorWidth: 20,
                    ),
                    labelPadding: const EdgeInsets.only(
                      right: 20,
                    ),
                    labelColor: AppColors.color333,
                    labelStyle: TextStyle(
                        fontSize: 32.customFit, fontWeight: fontWeightBold),
                    unselectedLabelColor: AppColors.color666,
                    unselectedLabelStyle: TextStyle(fontSize: 30.customFit),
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

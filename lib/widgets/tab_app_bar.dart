import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:flutter/material.dart';

import 'custom_tab_bar/custom_tab_bar.dart';
import 'custom_tab_bar/custom_tab_indicator.dart';

/// 自定义带TabBar的AppBar
class TabAppBar extends AppBar {
  // 如果需要用到单独的AppBar属性，需要自行在参数列表中添加，然后再super方法中设置
  TabAppBar({
    required BuildContext context,
    List<String>? tabs, // 标题栏
    TabController? tabController, // 标题栏对应的控制器
    List<Widget>? actions,
  }) : super(
            title: tabs != null && tabs.isNotEmpty
                ? Container(
                    width: double.infinity, // TabBar内容少时，保持左对齐
                    child: CustomTabBar(
                      labelStyle: TextStyle(
                          fontSize: 15, fontWeight: fontWeightSemiBold),
                      indicator: CustomUnderlineTabIndicator(
                          insets: const EdgeInsets.only(bottom: 17),
                          labelPadding: EdgeInsets.only(
                            right: 20,
                          )),
                      unselectedLabelStyle: TextStyle(fontSize: 12),
                      labelPadding: EdgeInsets.only(
                        right: 20,
                      ),
                      isScrollable: true,
                      controller: tabController,
                      tabs: tabs.map((e) => Tab(text: e)).toList(),
                    ),
                  )
                : Text(''),
            titleSpacing: 0,
            actions: actions);
}

import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:flutter/material.dart';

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
                ? Theme(
                    data: Theme.of(context).copyWith(
                        tabBarTheme: TabBarTheme(
                            labelPadding: EdgeInsets.fromLTRB(0, 0, 10, 0))),
                    child: Container(
                      width: double.infinity, // TabBar内容少时，保持左对齐
                      child: TabBar(
                        // onTap: (tab) {
                        //   print(tab);
                        // },
                        labelPadding: EdgeInsets.only(right: 20),
                        labelStyle: TextStyle(
                            fontSize: 15, fontWeight: fontWeightSemiBold),
                        unselectedLabelStyle: TextStyle(fontSize: 12),
                        isScrollable: true,
                        controller: tabController,
                        labelColor: Colors.black,
                        unselectedLabelColor: Colours.ADColor("#64696E"),
                        indicator: const BoxDecoration(),
                        // 隐藏指示器
                        indicatorWeight: 1,
                        indicatorPadding: EdgeInsets.symmetric(horizontal: 20),
                        indicatorColor: Colors.white,
                        tabs: tabs.map((e) => Tab(text: e)).toList(),
                      ),
                    ),
                  )
                : Text(''),
            titleSpacing: 0,
            actions: actions);
}

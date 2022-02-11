import 'package:cs2go_app/widgets/custom_tab_bar/custom_tab_bar.dart';
import 'package:cs2go_app/widgets/custom_tab_bar/custom_tab_indicator.dart';
import 'package:flutter/material.dart';

class DemoCustomTabBarPage extends StatefulWidget {
  const DemoCustomTabBarPage({Key? key}) : super(key: key);

  @override
  _DemoCustomTabBarPageState createState() => _DemoCustomTabBarPageState();
}

class _DemoCustomTabBarPageState extends State<DemoCustomTabBarPage>
    with SingleTickerProviderStateMixin {
  final tabs = ['风画庭', '雨韵舍', '雷鸣殿', '电疾堂', '霜寒阁', '雪月楼'];
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(vsync: this, length: tabs.length);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('自定义TabBar'),
      ),
      body: Container(
        child: ListView(
          children: <Widget>[
            Text("不设置indicator"),
            Container(color: Colors.red, child: demoTabBarFirst()),
            Text("适配TabBar高度，设置indicator"),
            Container(
                color: Colors.green, height: 100, child: demoTabBarSecond()),
            Text("labelPadding横向间距一致"),
            Container(color: Colors.red, child: demoTabBarThird()),
            Text("labelPadding横向间距不一致"),
            Container(color: Colors.red, child: demoTabBarFourth()),
            Text("labelPadding未适配"),
            Container(color: Colors.red, child: demoTabBarFifth()),
            Text("直接使用CustomTabBar替换系统TabBar\n"
                "提供默认的指示器样式和标签样色\n"
                "indicator相关属性非必要不设置\n"
                "如果TabBar高度不一致，造成指示条位置有偏移"
                "indicator: CustomUnderlineTabIndicator(insets: const EdgeInsets.only(bottom: [自定义高度]))"
                "只用通过此属性改变指示条位置"),
          ],
        ),
      ),
    );
  }

  Widget demoTabBarFirst() {
    return CustomTabBar(
      onTap: (tab) {
        print(tab);
      },
      labelStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      unselectedLabelStyle: TextStyle(fontSize: 16),
      isScrollable: true,
      controller: _tabController,
      tabs: tabs.map((e) => Tab(text: e)).toList(),
    );
  }

  Widget demoTabBarSecond() {
    return CustomTabBar(
      onTap: (tab) {
        print(tab);
      },
      indicator: CustomUnderlineTabIndicator(
          insets: const EdgeInsets.only(bottom: 44)),
      labelStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      unselectedLabelStyle: TextStyle(fontSize: 16),
      isScrollable: true,
      controller: _tabController,
      tabs: tabs.map((e) => Tab(text: e)).toList(),
    );
  }

  Widget demoTabBarThird() {
    return CustomTabBar(
      onTap: (tab) {
        print(tab);
      },
      indicator: CustomUnderlineTabIndicator(
          insets: const EdgeInsets.only(bottom: 18),
          labelPadding: EdgeInsets.only(left: 20, right: 20)),
      labelPadding: EdgeInsets.only(left: 20, right: 20),
      labelStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      unselectedLabelStyle: TextStyle(fontSize: 16),
      isScrollable: true,
      controller: _tabController,
      tabs: tabs.map((e) => Tab(text: e)).toList(),
    );
  }

  Widget demoTabBarFourth() {
    return CustomTabBar(
      onTap: (tab) {
        print(tab);
      },
      indicator: CustomUnderlineTabIndicator(
          insets: const EdgeInsets.only(bottom: 18),
          labelPadding: EdgeInsets.only(
            left: 20,
          )),
      labelPadding: EdgeInsets.only(
        left: 20,
      ),
      labelStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      unselectedLabelStyle: TextStyle(fontSize: 16),
      isScrollable: true,
      controller: _tabController,
      tabs: tabs.map((e) => Tab(text: e)).toList(),
    );
  }

  Widget demoTabBarFifth() {
    return CustomTabBar(
      onTap: (tab) {
        print(tab);
      },
      indicator: CustomUnderlineTabIndicator(
          insets: const EdgeInsets.only(bottom: 18)),
      labelPadding: EdgeInsets.only(
        right: 20,
      ),
      labelStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      unselectedLabelStyle: TextStyle(fontSize: 16),
      isScrollable: true,
      controller: _tabController,
      tabs: tabs.map((e) => Tab(text: e)).toList(),
    );
  }
}

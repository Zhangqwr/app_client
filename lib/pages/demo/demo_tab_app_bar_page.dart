import 'package:cs2go_app/widgets/tab_app_bar.dart';
import 'package:flutter/material.dart';

class DemoTabAppBarPage extends StatefulWidget {
  const DemoTabAppBarPage({Key? key}) : super(key: key);

  @override
  _DemoTabAppBarPageState createState() => _DemoTabAppBarPageState();
}

class _DemoTabAppBarPageState extends State<DemoTabAppBarPage>
    with SingleTickerProviderStateMixin {
  List<String> tabs = [];
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    tabs.add("第一个标签");
    tabs.add("第二个标签");
    tabs.add("第三个标签");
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
      appBar: TabAppBar(
          context: context, tabs: tabs, tabController: _tabController),
      body: _buildTabBarView(),
    );
  }

  Widget _buildTabBarView() {
    return TabBarView(
        controller: _tabController, children: _getTabBarViewSubView());
  }

  List<Widget> _getTabBarViewSubView() {
    List<Widget> children = [];
    for (final tabItem in tabs) {
      final widget = Container(
        child: Center(
          child: Text("${tabItem}"),
        ),
      );
      children.add(widget);
    }
    return children;
  }
}

import 'dart:math';

import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/custom_app_bar/tab_app_bar.dart';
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
        context: context,
        tabs: tabs,
        tabController: _tabController,
        leading: const CustomBackButton(),
      ),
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
      final widget = DemoTabAppBarPageSlice(
        title: tabItem,
      );
      children.add(widget);
    }
    return children;
  }
}

class DemoTabAppBarPageSlice extends StatefulWidget {
  final String title;

  const DemoTabAppBarPageSlice({Key? key, required this.title})
      : super(key: key);

  @override
  _DemoTabAppBarPageSliceState createState() => _DemoTabAppBarPageSliceState();
}

class _DemoTabAppBarPageSliceState extends State<DemoTabAppBarPageSlice>
    with AutomaticKeepAliveClientMixin {
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Text(widget.title + Random().nextInt(256).toString());
  }

  @override
  bool get wantKeepAlive => true;
}

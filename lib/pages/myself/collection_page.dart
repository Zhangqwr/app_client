import 'package:cs2go_app/pages/myself/follow_class.dart';
import 'package:cs2go_app/pages/myself/follow_market.dart';
import 'package:cs2go_app/widgets/tab_app_bar.dart';
import 'package:flutter/material.dart';

// 收藏页面类型
enum CollectionType {
  product, // 关注单品
  category, // 收藏品类
}

/// 收藏页面（关注单品、收藏品类）
class CollectionPage extends StatefulWidget {
  final CollectionType collectionType;

  const CollectionPage({Key? key, required this.collectionType})
      : super(key: key);

  @override
  _CollectionPageState createState() => _CollectionPageState();
}

class _CollectionPageState extends State<CollectionPage>
    with SingleTickerProviderStateMixin {
  List<String> tabs = [];
  late TabController _tabController;

  @override
  void initState() {
    super.initState();

    var initialIndex = 0;
    for (int i = 0; i < CollectionType.values.length; i++) {
      final type = CollectionType.values[i];
      if (type == widget.collectionType) {
        initialIndex = i;
      }
      switch (type) {
        case CollectionType.product:
          tabs.add('关注单品');
          break;
        case CollectionType.category:
          tabs.add('收藏品类');
          break;
        default:
      }
    }

    _tabController = TabController(
        vsync: this, length: tabs.length, initialIndex: initialIndex);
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
    for (int i = 0; i < CollectionType.values.length; i++) {
      final type = CollectionType.values[i];
      switch (type) {
        case CollectionType.product:
          children.add(const FollowMarketPage());
          break;
        case CollectionType.category:
          children.add(const FollowClassPage());
          break;
        default:
      }
    }
    return children;
  }
}

import 'dart:ffi';

import 'package:app_client/constants/colors.dart';
import 'package:app_client/models/view_model/user_model.dart';
import 'package:app_client/pages/market/widgets/ornaments_card.dart';
import 'package:app_client/widgets/net_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:app_client/pages/components/sliverAppBarDelegate.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

import 'model/itemListItem.dart';

class Market extends StatefulWidget {
  Market({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _MarketState createState() => _MarketState();
}

class _MarketState extends State<Market>
    with AutomaticKeepAliveClientMixin, TickerProviderStateMixin {
  final _tabs = ['风神传', '封妖志', "幻将录", "永恒传说", '封妖志', "幻将录", "永恒传说"];
  final _typeEntranceSizeMsg = GridViewCalculateSizeMsg(5, 5, 5, 1.0);
  final _mainListSizeMsg = GridViewCalculateSizeMsg(2, 5, 5, 1.0);
  final _typeEntranceData = [
    '匕首',
    '手套',
    '步枪',
    '手枪',
    '冲锋枪',
    '重型枪',
    '探员',
    '武器箱',
    '印花',
    '其它'
  ];
  final _filterTagsData = [
    'AK-1',
    'AK-2',
    'AK-3',
    'AK-4',
    'AK-5',
    'AK-6',
    'AK-7',
    'AK-8',
    'AK-9',
  ];
  late List<ItemListItem> _tmpListData;

  // 用于主菜单
  late TabController _tabController;

  // 用于筛选器
  late TabController _filterTabController;

  final double _searchBarHeight = 60;

  // 整个AppBar展开高度
  late double _allHeight;

  // 整个TabBar展开高度(包括TabBar高度和有筛选标签时的高度)
  late double _allTabBarHeight;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print('初始化商城页面');
    _tabController = TabController(length: _tabs.length, vsync: this);
    _filterTabController =
        TabController(length: _filterTagsData.length, vsync: this);

    // 模拟列表结果数据
    _tmpListData = [
      '匕首',
      '手套',
      '步枪',
      '手枪',
      '冲锋枪',
      '重型枪',
      '探员',
      '武器箱',
      '印花',
      '其它'
    ].map((e) {
      final itemListItem = ItemListItem();
      itemListItem.title = e;
      itemListItem.listPicUrl = 'https://via.placeholder.com/160x90';
      itemListItem.retailPrice = 101;
      itemListItem.counterPrice = 101;
      return itemListItem;
    }).toList();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _tabController.dispose();
    _filterTabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _allHeight = _searchBarHeight + _topTypeEntranceViewHeight();
    _allTabBarHeight = 45;
    if (_filterTagsData.length > 0) {
      _allTabBarHeight += 45;
    }
    return Consumer<UserModel>(builder: (context, model, child) {
      return Scaffold(
        appBar: AppBar(
          title: Text("饰品交易"),
          centerTitle: true,
          leading: GestureDetector(
            child: Container(
              padding: EdgeInsets.all(4),
              child: ClipOval(
                child: FadeInImage(
                  fit: BoxFit.cover,
                  placeholder: AssetImage("asset/images/tab/my_fill.png"),
                  image: NetworkImage(model.avatar),
                ),
              ),
            ),
            onTap: () {
              print("点击头像");
            },
          ),
          actions: <Widget>[
            _buildMsgIconWithBadge(),
            IconButton(
                icon: new Icon(Icons.search), tooltip: '搜索', onPressed: () {})
          ],
        ),
        body: NestedScrollView(
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return <Widget>[
              SliverOverlapAbsorber(
                handle:
                    NestedScrollView.sliverOverlapAbsorberHandleFor(context),
                sliver: SliverAppBar(
                  automaticallyImplyLeading: false,
                  forceElevated: innerBoxIsScrolled,
                  collapsedHeight: _allHeight,
                  expandedHeight: _allHeight,
                  toolbarHeight: 0,
                  // bottom: PreferredSize(
                  //   child: Container(),
                  //   preferredSize: Size.fromHeight(10),
                  // ),
                  // 延展空间
                  flexibleSpace: Column(
                    children: [
                      // 搜索
                      _buildTopSearchBarWidget(),
                      // 类型入口
                      _buildTopTypeEntranceView()
                    ],
                  ),
                ),
              ),
              SliverPersistentHeader(
                delegate: SliverAppBarDelegate(
                  minHeight: _allTabBarHeight, //收起的高度
                  maxHeight: _allTabBarHeight, //展开的最大高度
                  child: _initTabBar(),
                ),
                pinned: true,
              ),
            ];
          },
          body: _buildTabBarView(),
        ),
      );
    });
  }

  /*
  创建顶部搜索栏
  */
  Widget _buildTopSearchBarWidget() {
    return GestureDetector(
      child: Container(
        height: _searchBarHeight,
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: <Widget>[
              Expanded(
                  child: Container(
                alignment: Alignment.center,
                width: double.infinity,
                // height: 44,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(4)),
                ),
                padding:
                    EdgeInsets.only(left: 10, right: 30, top: 10, bottom: 10),
                child: Row(
                  children: <Widget>[
                    Icon(
                      Icons.search,
                      color: Colors.red,
                    ),
                    SizedBox(
                      width: 8,
                    ),
                    Text(
                      "请输入饰品名称",
                      style: TextStyle(
                          fontSize: 16,
                          color: Color(0xFF3a3a3b),
                          fontWeight: FontWeight.w400),
                      textAlign: TextAlign.left,
                    ),
                  ],
                ),
              )),
              SizedBox(
                width: 10,
              ),
              ClipRRect(
                borderRadius: BorderRadius.all(Radius.circular(5)),
                child: Image(
                  width: 30,
                  height: 30,
                  fit: BoxFit.cover,
                  image: NetworkImage(
                      'https://lupic.cdn.bcebos.com/20210629/1629172_14.jpg'),
                ),
              )
            ],
          ),
        ),
      ),
      onTap: () {
        print('触发搜索按钮');
      },
    );
  }

  /// 初始化tab Menu
  /// 这个Widget 可用于bottom以及center中部菜单
  /// 可用于 [appBar]的[bottom]
  /// 可用于[body]的item
  Widget _initTabBar() {
    return Stack(alignment: Alignment.center, children: <Widget>[
      Container(
        color: Colors.white,
      ),
      Column(
        children: [
          Container(
            height: 45,
            child: Stack(
              children: [
                _initTabItem(),
                Positioned(
                  width: 20,
                  right: 60,
                  top: 0,
                  bottom: 0,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          Color(0xB3FFFFFF),
                          Colors.white,
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 0,
                  top: 0,
                  bottom: 0,
                  width: 60,
                  child: GestureDetector(
                    child: Icon(Icons.keyboard_arrow_right),
                    onTap: () {
                      print('点击筛选按钮');
                    },
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 45,
            child: Stack(
              children: [
                _initFilterTabItem(),
                Positioned(
                  width: 20,
                  right: 60,
                  top: 0,
                  bottom: 0,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          Color(0xB3FFFFFF),
                          Colors.white,
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 0,
                  top: 0,
                  bottom: 0,
                  width: 60,
                  child: GestureDetector(
                    child: Row(
                      children: [
                        Icon(Icons.close),
                        Text(
                          '重置',
                          style: TextStyle(color: Colors.red),
                        ),
                      ],
                    ),
                    onTap: () {
                      print('点击筛选按钮');
                    },
                  ),
                ),
              ],
            ),
          )
        ],
      )
    ]);
  }

  /// 初始化每一个tabBar的每一个item ,主要用于[_initTabBar]
  Widget _initTabItem() {
    return Container(
        margin: EdgeInsets.only(right: 60),
        child: TabBar(
          controller: _tabController,
          onTap: (tab) => print(tab),
          labelStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          unselectedLabelStyle: TextStyle(fontSize: 16),
          isScrollable: true,
          labelColor: Colors.blue,
          indicatorWeight: 3,
          indicatorPadding: EdgeInsets.symmetric(horizontal: 10),
          unselectedLabelColor: Colors.grey,
          indicatorColor: Colors.orangeAccent,
          tabs: _tabs.map((e) => Tab(text: e)).toList(),
        ));
  }

  /// 初始化筛选器的每一个tabBar的每一个item ,主要用于[_initTabBar]
  Widget _initFilterTabItem() {
    return Container(
        margin: EdgeInsets.only(right: 60),
        child: MasonryGridView.count(
          padding: EdgeInsets.fromLTRB(16, 0, 20, 0),
          itemCount: _filterTagsData.length,
          scrollDirection: Axis.horizontal,
          crossAxisCount: 1,
          mainAxisSpacing: 5,
          crossAxisSpacing: 2,
          //交叉轴间距
          itemBuilder: (context, index) {
            return Container(
                margin: EdgeInsets.symmetric(vertical: 10),
                padding: EdgeInsets.symmetric(horizontal: 6),
                alignment: Alignment.center,
                height: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.yellow,
                  borderRadius: BorderRadius.circular(2),
                  border: Border.all(
                    color: Colors.grey,
                    width: 1,
                    style: BorderStyle.solid,
                  ),
                ),
                child: Row(
                  children: [
                    Text(
                      '${_filterTagsData[index]}',
                      style: TextStyle(color: Colors.red),
                    ),
                    Icon(Icons.close)
                  ],
                ));
          },
        ));
  }

  /*
  创建主体列表
  */
  Widget _buildTabBarView() {
    return TabBarView(
        controller: _tabController,
        children: _tabs.map((String name) {
          return SafeArea(
            top: false,
            bottom: false,
            child: Builder(
              builder: (BuildContext context) {
                return Container(
                  margin: EdgeInsets.all(10),
                  child: MasonryGridView.count(
                    itemCount: _tmpListData.length,
                    crossAxisCount: _mainListSizeMsg.crossAxisCount,
                    //条目个数
                    mainAxisSpacing: _mainListSizeMsg.mainAxisSpacing,
                    //主轴间距
                    crossAxisSpacing: _mainListSizeMsg.crossAxisSpacing,
                    //交叉轴间距
                    itemBuilder: (context, index) {
                      return OrnamentsCard(item: _tmpListData[index]);
                    },
                  ),
                );
              },
            ),
          );
        }).toList());
  }

  /*
  创建顶部未读消息按钮
  */
  Widget _buildMsgIconWithBadge() {
    int counter = 8;
    return Container(
      child: Center(
          child: Stack(
        children: <Widget>[
          IconButton(
              icon: Icon(
                Icons.business_center,
                color: Color(0xFF3a3737),
              ),
              onPressed: () {}),
          counter != 0
              ? Positioned(
                  right: 11,
                  top: 11,
                  child: Container(
                    padding: EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    constraints: BoxConstraints(
                      minWidth: 14,
                      minHeight: 14,
                    ),
                    child: Text(
                      '$counter',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 8,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              : Container()
        ],
      )),
    );
  }

  /*
  创建顶部类型入口View
  */
  Widget _buildTopTypeEntranceView() {
    return Container(
      height: _topTypeEntranceViewHeight(),
      child: GridView.builder(
          itemCount: _typeEntranceData.length,
          scrollDirection: Axis.vertical,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              //网格代理：定交叉轴数目
              crossAxisCount: _typeEntranceSizeMsg.crossAxisCount, //条目个数
              mainAxisSpacing: _typeEntranceSizeMsg.mainAxisSpacing, //主轴间距
              crossAxisSpacing: _typeEntranceSizeMsg.crossAxisSpacing, //交叉轴间距
              childAspectRatio: _typeEntranceSizeMsg.childAspectRatio // 宽高比
              ),
          itemBuilder: (_, int position) =>
              _buildEntranceItem(_typeEntranceData[position])),
    );
  }

  /*
  计算顶部分类入口高度
  */
  double _topTypeEntranceViewHeight() {
    final double itemWidth = (MediaQuery.of(context).size.width -
            (_typeEntranceSizeMsg.crossAxisSpacing *
                (_typeEntranceSizeMsg.crossAxisCount - 1))) /
        _typeEntranceSizeMsg.crossAxisCount;
    final double itemHeight = itemWidth / _typeEntranceSizeMsg.childAspectRatio;
    final int row =
        (_typeEntranceData.length / _typeEntranceSizeMsg.crossAxisCount).ceil();
    final resultHeight =
        itemHeight * row + _typeEntranceSizeMsg.mainAxisSpacing * (row - 1);
    return resultHeight;
  }

  /*
  创建顶部类型入口Item
  */

  Widget _buildEntranceItem(String title) {
    return GestureDetector(
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4), color: Colors.white),
        child: Column(
          children: <Widget>[
            Expanded(
              flex: 2,
              child: Container(
                padding: EdgeInsets.all(5),
                child: NetImage(
                  imageUrl: 'https://via.placeholder.com/160x90',
                  fit: BoxFit.cover,
                  fontSize: 12,
                ),
              ),
            ),
            Expanded(
                flex: 1,
                child: Container(
                  padding: EdgeInsets.only(
                    bottom: 4,
                  ),
                  child: Center(
                    child: Text(
                      title,
                      style: TextStyle(color: Colors.black, shadows: [
                        Shadow(
                            color: Colors.black,
                            offset: Offset(.5, .5),
                            blurRadius: 2)
                      ]),
                    ),
                  ),
                )),
          ],
        ),
      ),
      onTap: () {
        print("点击：${title}");
      },
    );
    // return Container(
    //   alignment: Alignment.center,
    //   color: Colors.deepOrangeAccent,
    //   child: Text(
    //     title,
    //     style: TextStyle(color: Colors.white, shadows: [
    //       Shadow(color: Colors.black, offset: Offset(.5, .5), blurRadius: 2)
    //     ]),
    //   ),
    // );
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}

/*
计算固定Gridview尺寸所使用到的相关属性
*/
class GridViewCalculateSizeMsg extends Object {
  // 交叉轴条目个数
  int crossAxisCount;

  //主轴间距
  double mainAxisSpacing;

  //交叉轴间距
  double crossAxisSpacing;

  // 宽高比
  double childAspectRatio;

  // 构造函数
  GridViewCalculateSizeMsg(this.crossAxisCount, this.mainAxisSpacing,
      this.crossAxisSpacing, this.childAspectRatio);
}

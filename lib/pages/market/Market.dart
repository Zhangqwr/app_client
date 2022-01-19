import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/market/widgets/market_filter.dart';
import 'package:cs2go_app/pages/market/widgets/card_list.dart';
import 'package:cs2go_app/widgets/custom_preferred_size.dart';
import 'package:cs2go_app/widgets/loading.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:badges/badges.dart';
import 'package:flutter/material.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:provider/provider.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:provider/provider.dart';

import 'filter.dart';

class Market extends StatefulWidget {
  Market({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _MarketState createState() => _MarketState();
}

class _MarketState extends State<Market>
    with AutomaticKeepAliveClientMixin, TickerProviderStateMixin {
  final _tabs = ['风神传', '封妖志', "幻将录", "永恒传说", '封妖志', "幻将录", "永恒传说"];
  final _typeEntranceSizeMsg = GridViewCalculateSizeMsg(5, 5, 5, 1.0, EdgeInsets.fromLTRB(16, 10, 16, 10));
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

  // 用于主菜单
  late TabController _tabController;

  // 用于筛选器
  late TabController _filterTabController;

  final double _searchBarHeight = 60;

  // 用于处理leading Icon的位置
  final double _iconLeftMargin = 16;
  final double _iconOtherMargin = 5;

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
          backgroundColor: Colors.transparent,
          elevation:0,
          foregroundColor: Colors.black,
          title: Text("饰品交易"),
          centerTitle: true,
          leadingWidth: kToolbarHeight + (_iconLeftMargin - _iconOtherMargin),
          leading: GestureDetector(
            child: Container(
              padding: EdgeInsets.only(
                  left: _iconLeftMargin,
                  right: _iconOtherMargin,
                  top: _iconOtherMargin,
                  bottom: _iconOtherMargin),
              child: ClipOval(
                child: NetImage(
                  fit: BoxFit.cover,
                  placeholder: Assets.images.home.logoPic,
                  url: model.avatar,
                ),
              ),
            ),
            onTap: () {
              print("点击头像");
            },
          ),
          actions: <Widget>[
            IconButton(
                onPressed: () {
                  // NavigatorUtils.pushNamed(context, RouteName.myMessages);
                },
                icon: Badge(
                  toAnimate: false,
                  shape: BadgeShape.square,
                  borderRadius: BorderRadius.circular(9),
                  // position: BadgePosition.topEnd(top: -12, end: -20),
                  padding: EdgeInsets.all(3),
                  badgeContent: Text(
                    '99+',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold),
                  ),
                  child: IconFont(IconNames.icon_news),
                )),
          ],
        ),
        body: NestedScrollView(
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return <Widget>[
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    // 搜索
                    _buildTopSearchBarWidget(),
                    // 类型入口
                    _buildTopTypeEntranceView()
                  ],
                ),
              ),
              SliverOverlapAbsorber(
                handle:
                    NestedScrollView.sliverOverlapAbsorberHandleFor(context),
                sliver: SliverAppBar(
                  pinned: true,
                  forceElevated: innerBoxIsScrolled,
                  toolbarHeight: 0,
                  bottom: CustomPreferredSizeWidget(
                    child: _initTabBar(),
                    height: _allTabBarHeight,
                  ),
                ),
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
                // child: Image(
                //   width: 30,
                //   height: 30,
                //   fit: BoxFit.cover,
                //   image: NetworkImage('https://via.placeholder.com/50x50'),
                // ),
                child: NetImage(
                  width: 30,
                  height: 30,
                  fit: BoxFit.cover,
                  url: 'https://via.placeholder.com/50x50',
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
      Column(
        children: [
          Container(
            height: 45,
            child: Stack(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _initTabItem(),
                      flex: 1,
                    ),
                    Container(
                      width: 60,
                      child: GestureDetector(
                        child: Icon(Icons.keyboard_arrow_right),
                        onTap: () {
                          showMaterialModalBottomSheet(
                            context: context,
                            backgroundColor: Colors.transparent,
                            builder: (context) => NestedScrollModal(),
                          );
                        },
                      ),
                    ),
                  ],
                ),
                // _initTabItem(),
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
                      _showMarketFilterView();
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
        child: TabBar(
      controller: _tabController,
      onTap: (tab) => print(tab),
      labelStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      isScrollable: true,
      labelColor: Colors.blue,
      indicatorWeight: 2,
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
        return CardList(name: name);
      }).toList(),
    );
  }

  /*
  创建顶部类型入口View
  */
  Widget _buildTopTypeEntranceView() {
    return Container(
      color: Colors.red,
      height: _topTypeEntranceViewHeight(),
      child: GridView.builder(
        padding: _typeEntranceSizeMsg.padding,
          physics: const NeverScrollableScrollPhysics(),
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
    final double itemWidth = (MediaQuery.of(context).size.width - _typeEntranceSizeMsg.padding.left - _typeEntranceSizeMsg.padding.right - (_typeEntranceSizeMsg.crossAxisSpacing *
                (_typeEntranceSizeMsg.crossAxisCount - 1))) /
        _typeEntranceSizeMsg.crossAxisCount;
    final double itemHeight = itemWidth / _typeEntranceSizeMsg.childAspectRatio;
    final int row =
        (_typeEntranceData.length / _typeEntranceSizeMsg.crossAxisCount).ceil();
    final resultHeight = _typeEntranceSizeMsg.padding.top + _typeEntranceSizeMsg.padding.bottom + itemHeight * row + _typeEntranceSizeMsg.mainAxisSpacing * (row - 1);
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
                  url: 'https://via.placeholder.com/160x90',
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

  /// 展示筛选视图
  void _showMarketFilterView() {
    // 高度为屏幕的百分比
    final maxHeight = MediaQuery.of(context).size.height * 0.6;
    showModalBottomSheet<void>(
        isScrollControlled: true,
        constraints: BoxConstraints(maxHeight: maxHeight),
        context: context,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10),
            topRight: Radius.circular(10),
          ),
        ),
        builder: (BuildContext context) {
          return MarketFilterWidget();
        });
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

  EdgeInsets padding;

  // 构造函数
  GridViewCalculateSizeMsg(this.crossAxisCount, this.mainAxisSpacing,
      this.crossAxisSpacing, this.childAspectRatio, this.padding);
}

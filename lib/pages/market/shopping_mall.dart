import 'dart:convert';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/market/model/goods_entrance.dart';
import 'package:cs2go_app/pages/market/model/goods_filter_sort.dart';
import 'package:cs2go_app/pages/market/widgets/market_filter.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/provider/market_filter_model.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/widgets/custom_preferred_size.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:badges/badges.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class ShoppingMall extends StatefulWidget {
  ShoppingMall({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _ShoppingMallState createState() => _ShoppingMallState();
}

class _ShoppingMallState extends State<ShoppingMall>
    with AutomaticKeepAliveClientMixin, TickerProviderStateMixin {
  late TextEditingController _controller;
  List<GoodsFilterSort> _listSortData = [];
  final _typeEntranceSizeMsg = GridViewCalculateSizeMsg(
      5, 5, 5, 1.0, EdgeInsets.fromLTRB(16, 10, 16, 10));
  List<GoodsEntrance> _typeEntranceData = [];
  RefreshController _refreshController =
      RefreshController(initialRefresh: false);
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

  final double _searchBarHeight = kCustomDefaultSearchBarHeight;

  // 用于处理leading Icon的位置
  final double _iconLeftMargin = 16;
  final double _iconOtherMargin = 5;

  // 整个AppBar展开高度
  late double _allHeight;

  // 整个TabBar展开高度(包括TabBar高度和有筛选标签时的高度)
  late double _allTabBarHeight;

  // 负责主体列表数据及刷新
  late MarketHomeDataListModel _listModel;
  late RefreshListView _contentList;

  // 负责筛选器数据
  late MarketFilterModel _filterModel;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print('初始化商城页面');


    _filterModel = MarketFilterModel(context);
    _setTextEditingController();

    // 解析物品分类
    Future<String> typeLoadStr =
        DefaultAssetBundle.of(context).loadString($AssetJsonGen().goodsType);
    typeLoadStr.then((String value) {
      setState(() {
        final jsonObj = json.decode(value);
        for (int i = 0; i < jsonObj.length; i++) {
          final item = jsonObj[i];
          // 获取到一级武器分类
          if (item["level"] == 1) {
            final firstGoodsList = item["list"];
            _typeEntranceData = getGoodsEntranceList(firstGoodsList);
            print(_typeEntranceData);
            break;
          }
        }
      });
    });

    // 解析排序选项
    Future<String> filterSortLoadStr = DefaultAssetBundle.of(context)
        .loadString($AssetJsonGen().marketHomeFilter);
    filterSortLoadStr.then((String value) {
      setState(() {
        _listSortData = getGoodsFilterSortList(json.decode(value));
        _tabController =
            TabController(length: _listSortData.length, vsync: this);
      });
    });

    // // 解析筛选分类选项
    // Future<String> filterLoadStr = DefaultAssetBundle.of(context)
    //     .loadString($AssetJsonGen().marketFilterSections);
    // filterLoadStr.then((String value) {
    //   setState(() {
    //     print('筛选分类调用成功');
    //     List<GoodsFilterSectionClass> list = getGoodsFilterSectionClassList(json.decode(value));
    //     list.map((e) {
    //       print(e.title);
    //     });
    //   });
    // });

    _tabController = TabController(length: _listSortData.length, vsync: this);
    _filterTabController =
        TabController(length: _filterTagsData.length, vsync: this);

    _listModel = MarketHomeDataListModel();
    _contentList = RefreshListView(model: _listModel);
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _tabController.dispose();
    _filterTabController.dispose();
    _controller.dispose();
    super.dispose();
  }

  _setTextEditingController() {
    String textValue = "";
    _controller = TextEditingController.fromValue(TextEditingValue(
      // 设置内容
        text: textValue,
        // 保持光标在最后
        selection: TextSelection.fromPosition(TextPosition(
            affinity: TextAffinity.downstream, offset: textValue.length))));
  }

  @override
  Widget build(BuildContext context) {
    // 解析筛选顶级分类选项
    // Future<String> filterLoadStr = DefaultAssetBundle.of(context)
    //     .loadString($AssetJsonGen().marketFilterSections);
    // // 解析武器列表
    // Future<String> goodsTypeLoadStr = DefaultAssetBundle.of(context)
    //     .loadString($AssetJsonGen().goodsType);
    // Future.wait([filterLoadStr,goodsTypeLoadStr]).then((value) {
    //   // 筛选项json字符串
    //   final filterJson = value[0];
    //   // 武器分类json字符串
    //   final goodsTypeJson = value[1];
    //   // print(filterJson);
    //   List<GoodsFilterSectionClass> filterList = getGoodsFilterSectionClassList(json.decode(filterJson));
    //   List<GoodsFilterSectionClass> goodsList = getGoodsFilterSectionClassList(json.decode(filterJson));
    //   // print(list);
    //   for (int i = 0; i < filterList.length; i++) {
    //     final item = filterList[i];
    //     print(item.title);
    //     if (item.id == 1) {
    //       // 价格
    //       GoodsFilterSectionClassItem priceItem =
    //           GoodsFilterSectionClassItem(1, "价格区间（元）");
    //       item.list = [priceItem];
    //     } else if (item.id == 4) {
    //       // 类型
    //     }
    //   }
    //   // print(value);
    // }).catchError((e) {
    //   print(e);
    // });

    // filterLoadStr.then((String value) {
    //   // setState(() {
    //     print('筛选分类调用成功');
    //     List<GoodsFilterSectionClass> list = getGoodsFilterSectionClassList(json.decode(value));
    //     print(list);
    //     for (int i = 0; i < list.length; i++) {
    //       final item = list[i];
    //       print(item.title);
    //       if (item.title == '价格') {
    //         GoodsFilterSectionClassItem priceItem = GoodsFilterSectionClassItem(1, "价格区间（元）");
    //         item.list = [priceItem];
    //       } else if (item.title == '类别') {
    //
    //       } else if (item.title == '外观') {
    //
    //       } else if (item.title == '类型') {
    //
    //       } else if (item.title == '品质') {
    //
    //       } else if (item.title == '颜色') {
    //
    //       }
    //     }
    //   // });
    // });

    _allHeight = _searchBarHeight + _topTypeEntranceViewHeight();
    _allTabBarHeight = 45;
    if (_filterTagsData.length > 0) {
      _allTabBarHeight += 45;
    }
    return Consumer<UserModel>(builder: (context, model, child) {
      return Theme(
        data: Theme.of(context).copyWith(
          scaffoldBackgroundColor: Colors.transparent,
        ),
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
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
                    child: IconFont(
                      IconNames.icon_news,
                      size: 17,
                    ),
                  )),
            ],
          ),
          body: NestedScrollView(
            headerSliverBuilder:
                (BuildContext context, bool innerBoxIsScrolled) => [
              SliverAppBar(
                expandedHeight: (_allHeight + _allTabBarHeight),
                pinned: true,
                floating: true,
                flexibleSpace: FlexibleSpaceBar(
                    centerTitle: true,
                    collapseMode: CollapseMode.pin,
                    background: Column(
                      children: [
                        // 搜索
                      SearchWidget(
                      controller: _controller,
                      onEditingClick: (value) {
                        NavigatorUtils.push(context, SearchIndexPageRoute());
                      },
                    ),
                        // 类型入口
                        _buildTopTypeEntranceView()
                      ],
                    )),
                bottom: CustomPreferredSizeWidget(
                  child: _initTabBar(),
                  height: _allTabBarHeight,
                ),
              ),
            ],
            body: _buildTabBarView(),
          ),
        ),
      );
    });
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
                _initTabItem(),
                Positioned(
                  width: 20,
                  right: 50,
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
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      setState(() {
                        _showMarketFilterView();
                      });
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        IconFont(
                          IconNames.icon_screen,
                          size: 12,
                          color: "#8C9196",
                        ),
                        SizedBox(
                          width: 16,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          _filterTagsData.length > 0
              ? Container(
                  height: 45,
                  child: Stack(
                    children: [
                      _initFilterTabItem(),
                      Positioned(
                        width: 20,
                        right: 50,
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
                        width: 50,
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () {
                            print('点击筛选按钮');
                            setState(() {
                              _filterTagsData.clear();
                            });
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                '重置',
                                style: TextStyle(
                                    color: Colours.ADColor("#737478"),
                                    fontSize: 11),
                              ),
                              SizedBox(
                                width: 16,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              : Container(),
        ],
      )
    ]);
  }

  /// 初始化每一个tabBar的每一个item ,主要用于[_initTabBar]
  Widget _initTabItem() {
    return Container(
        margin: EdgeInsets.only(right: 50),
        child: TabBar(
          controller: _tabController,
          onTap: (tab) {
            final item = _listSortData[tab];
            _listModel.setOrderBy(item.key);
          },
          labelStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          isScrollable: true,
          labelColor: Colors.blue,
          indicatorWeight: 2,
          indicatorPadding: EdgeInsets.symmetric(horizontal: 10),
          unselectedLabelColor: Colors.grey,
          indicatorColor: Colors.orangeAccent,
          tabs: _listSortData.map((e) => Tab(text: e.title)).toList(),
        ));
  }

  /// 初始化筛选器的每一个tabBar的每一个item ,主要用于[_initTabBar]
  Widget _initFilterTabItem() {
    return Container(
        margin: EdgeInsets.only(right: 50),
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
                  borderRadius: BorderRadius.circular(2),
                  border: Border.all(
                    color: Colours.ADColor("#757575"),
                    width: 0.5,
                    style: BorderStyle.solid,
                  ),
                ),
                child: Row(
                  children: [
                    Text(
                      '${_filterTagsData[index]}',
                      style: TextStyle(color: Colours.ADColor("#14181C")),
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
    return _contentList;
  }

  /*
  创建顶部类型入口View
  */
  Widget _buildTopTypeEntranceView() {
    return Container(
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
    final double itemWidth = (MediaQuery.of(context).size.width -
            _typeEntranceSizeMsg.padding.left -
            _typeEntranceSizeMsg.padding.right -
            (_typeEntranceSizeMsg.crossAxisSpacing *
                (_typeEntranceSizeMsg.crossAxisCount - 1))) /
        _typeEntranceSizeMsg.crossAxisCount;
    final double itemHeight = itemWidth / _typeEntranceSizeMsg.childAspectRatio;
    final int row =
        (_typeEntranceData.length / _typeEntranceSizeMsg.crossAxisCount).ceil();
    final resultHeight = _typeEntranceSizeMsg.padding.top +
        _typeEntranceSizeMsg.padding.bottom +
        itemHeight * row +
        _typeEntranceSizeMsg.mainAxisSpacing * (row - 1);
    return resultHeight;
  }

  /*
  创建顶部类型入口Item
  */

  Widget _buildEntranceItem(GoodsEntrance item) {
    return GestureDetector(
      child: Container(
        decoration: BoxDecoration(
            // borderRadius: BorderRadius.circular(4), color: Colors.white
            ),
        child: Column(
          children: <Widget>[
            Expanded(
              flex: 2,
              child: Container(
                padding: EdgeInsets.all(5),
                child: NetImage(
                  url: item.icon,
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
                      item.name,
                      style: TextStyle(color: Colors.black, shadows: [
                        // Shadow(
                        //     color: Colors.black,
                        //     offset: Offset(.5, .5),
                        //     blurRadius: 2
                        // )
                      ]),
                    ),
                  ),
                )),
          ],
        ),
      ),
      onTap: () {
        // print("点击：${title}");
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
          return MarketFilterWidget(
              filterModel: _filterModel,
              onTap: () {
                print('要刷新了');
                _listModel.reloadData();
              });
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

class RefreshListView extends StatefulWidget {
  RefreshListView({Key? key, required this.model}) : super(key: key);

  final MarketHomeDataListModel model;

  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _RefreshListViewState();
  }
}

class _RefreshListViewState extends State<RefreshListView> {
  List<String> items = ["122", "2", "3", "4", "5", "6", "7", "8"];
  RefreshController _refreshController =
      RefreshController(initialRefresh: true);

  void _onRefresh() async {
    // monitor network fetch
    await Future.delayed(Duration(milliseconds: 1000));
    // if failed,use refreshFailed()
    _refreshController.refreshCompleted();
  }

  void _onLoading() async {
    // monitor network fetch
    await Future.delayed(Duration(milliseconds: 250));
    // if failed,use loadFailed(),if no data return,use LoadNodata()
    items.add((items.length + 1).toString());
    if (mounted) setState(() {});
    _refreshController.loadComplete();
  }

  @override
  void initState() {
    super.initState();
    print("创建主列表");
  }

  @override
  Widget build(BuildContext context) {
    return ProviderWidget<MarketHomeDataListModel>(
      builder: buildFollowMarket,
      model: widget.model,
      onModelReady: (model) => model.initData(),
      autoDispose: true,
      child: buildFollowMarket(context, widget.model, null),
    );
  }

  Widget buildFollowMarket(
      BuildContext context, MarketHomeDataListModel model, Widget? child) {
    if (model.isBusy) {
      return Container();
    }
    // return Text("我是列表,长度：" + model.list.length.toString() );
    return SmartRefresher(
        controller: model.refreshController,
        header: WaterDropHeader(),
        footer: RefresherFooter(),
        onRefresh: model.refresh,
        onLoading: model.loadMore,
        enablePullUp: true,
        child: ListView.separated(
            itemCount: model.list.length,
            separatorBuilder: (context, index) => Divider(
                  indent: 10,
                  endIndent: 10,
                  height: 1,
                ),
            itemBuilder: (context, index) {
              Market item = model.list[index];

              return GestureDetector(
                onTap: () {
                  // Navigator.of(context).push(
                  //   new MaterialPageRoute(builder: (context) => new TradeOfferDetail(offerId: item.offerId)),
                  // ).then((data) => {
                  //   if (data == 'refresh'){
                  //     model.refresh(),
                  //   }
                  // });
                },
                child: buildMarket(context, item),
              );
            }));
  }

  Widget buildMarket(BuildContext context, Market item) {
    return Container(
      margin: EdgeInsets.only(bottom: 10, left: 10, right: 10),
      padding: EdgeInsets.only(top: 16, left: 16, right: 16),
      decoration: BoxDecoration(
        color: Colours.transaction_bg,
        //设置四周圆角 角度
        borderRadius: BorderRadius.all(Radius.circular(6.0)),
        //设置四周边框
        border: Border.all(width: 1, color: AppColors.appBackground),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: <Widget>[
          Container(
            padding: EdgeInsets.only(bottom: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                Text('haha'),
              ],
            ),
          ),
          Divider(
            color: AppColors.settingArrow,
            height: 1,
          ),
        ],
      ),
    );
  }

  // don't forget to dispose refreshController
  @override
  void dispose() {
    // TODO: implement dispose
    _refreshController.dispose();
    super.dispose();
  }
}

class MarketHomeDataListModel extends ViewStateRefreshListModel<Market> {
  // 排序
  int _orderBy = 0;

  int get orderBy => _orderBy;

  // 更新语言
  void setOrderBy(int orderBy) {
    _orderBy = orderBy;
    reloadData();
    notifyListeners();
  }

  void reloadData() {
    refresh();
  }

  Future<List<FollowMarket>> loadData2({int pageNum = 1}) async {
    final api = getOpenapi().getMeApi();
    Response<PageFollowMarket> resp =
    await api.followMarketList(page: pageNum, size: 20);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      final result = resp.data!.items.asList();
      return result;
      // return resp.data!.items.asList();
    }
    return [];
  }

  @override
  // Future<List<Market>> loadData({int pageNum = 1}) async {
    Future<List<Market>> loadData({int pageNum = 1}) async {
    // final api = getOpenapi().getMarketApi();
    // Response<PageMarket> resp =
    // await api.filterMarket(page: pageNum, size: 20, orderBy: orderBy);
    // if (resp.statusCode == 200 && resp.data!.code == 0) {
    //   return resp.data!.items.asList();
    // }
    // return [];
    final api = getOpenapi().getMarketApi();
    Response<PageMarket> resp =
    await api.filterMarket(page: pageNum, size: 20);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      final result = resp.data!.items.asList();
      return result;
    }
    return [];

    // final int orderBy = 56; // int | null/0:默认 1：价格升序 2:价格降序 3：折扣最大 4：折扣最小
    // final int minPrice = 56; // int |
    // final int maxPrice = 56; // int |
    // final String type = ''; // String | 手枪、匕首、步枪等
    // final String weapon = ''; // String | 刺刀、蝴蝶刀、沙漠之鹰、运动手套等
    // final String quality = ''; // String | 普通、纪念品、StatTrak™等
    // final String exterior = ''; // String | 崭新出厂，略有磨损等（多选用,隔开）
    // final String rarity = ''; // String | 违禁、隐秘、保密、受限等（多选用,隔开）
    // final String color = ''; // String | 红、蓝、绿等
    // final String keyword = ''; // String |
    // final String itemSet = ''; // String | 激流大行动、蛇噬、狂牙大行动等
    // final int page = 56; // int |
    // final int size = 56; // int |


  }
}

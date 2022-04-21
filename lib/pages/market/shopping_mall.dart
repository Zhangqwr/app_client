import 'dart:convert';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/events/tabbar_select_change_event.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/app_main/app_main.dart';
import 'package:cs2go_app/pages/market/model/goods_filter_section_item.dart';
import 'package:cs2go_app/pages/market/model/goods_filter_sort.dart';
import 'package:cs2go_app/pages/market/widgets/common_filter_mixin.dart';
import 'package:cs2go_app/pages/market/widgets/goods_filter_list_view.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/provider/market_filter_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:cs2go_app/utils/widget_utils.dart';
import 'package:cs2go_app/widgets/build_universal_widget.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:cs2go_app/widgets/custom_preferred_size.dart';
import 'package:cs2go_app/widgets/custom_tab_bar/custom_tab_bar.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

import '../../widgets/custom_tab_bar/custom_tab_indicator.dart';
import 'model/gridview_calculate_size_msg.dart';

class ShoppingMall extends StatefulWidget {
  const ShoppingMall({Key? key}) : super(key: key);

  @override
  _ShoppingMallState createState() => _ShoppingMallState();
}

class _ShoppingMallState extends State<ShoppingMall>
    with
        AutomaticKeepAliveClientMixin,
        TickerProviderStateMixin,
        CommonFilterMixin {
  // 用于页面数据异步初始化
  late Future<void>? _calculation;
  late TextEditingController _controller;
  List<GoodsFilterSort> _listSortData = [];
  late GridViewCalculateSizeMsg _typeEntranceSizeMsg;
  final List<GoodsFilterSectionItem> _typeEntranceData = [];

  // 用于主菜单
  late TabController _tabController;

  final double _searchBarHeight = 0;

  // 用于处理leading Icon的位置
  final double _iconLeftMargin = 16;
  final double _iconOtherMargin = 10;

  // 整个AppBar展开高度
  late double _allHeight;

  // 整个TabBar展开高度(包括TabBar高度和有筛选标签时的高度)
  late double _allTabBarHeight;

  // 负责主体列表数据及刷新
  late MarketHomeDataListModel _listModel;
  GoodsFilterListView? _contentList;

  // 负责筛选器数据
  late MarketFilterModel _filterModel;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    // 顶部快捷入口计算相关属性
    _typeEntranceSizeMsg = GridViewCalculateSizeMsg(
        5, 16, 35, 1.0, const EdgeInsets.fromLTRB(16, 0, 16, 10));
    _typeEntranceSizeMsg.titleHeight = 12;
    _setTextEditingController();

    _calculation = _initPageData();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _tabController.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Stack(
      children: [
        getHomePageBackground(),
        Consumer<UserModel>(builder: (context, model, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              scaffoldBackgroundColor: Colors.transparent,
            ),
            child: Scaffold(
                appBar: _buildAppBar(context, model),
                body: FutureBuilder(
                  future: _calculation,
                  builder:
                      (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
                    if (snapshot.connectionState == ConnectionState.none ||
                        snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primaryYellow,
                        ),
                      );
                    } else {
                      if (snapshot.hasError) {
                        return Center(
                          child: Text(S.of(context).pageInitError),
                        );
                      } else {
                        // 计算顶部内容区域高度
                        _allHeight =
                            _searchBarHeight + _topTypeEntranceViewHeight();
                        // 计算中间筛选TabBar高度
                        _allTabBarHeight = 45;
                        if (_filterModel.selectedItems.isNotEmpty) {
                          _allTabBarHeight += 45;
                        }
                        return Column(
                          children: [
                            Gaps.vGap5,
                            SizedBox(
                              height: 45,
                              child: Stack(
                                children: [
                                  // Container(
                                  //   decoration: const BoxDecoration(
                                  //       color: AppColors.mainBackground,
                                  //       borderRadius: BorderRadius.vertical(
                                  //           top: Radius.circular(20))),
                                  // ),
                                  Positioned(
                                    left: 0,
                                    bottom: 0,
                                    right: 0,
                                    child: SearchWidget(
                                      controller: _controller,
                                      onEditingClick: (value) {
                                        NavigatorUtils.push(
                                            context, SearchIndexPageRoute());
                                      },
                                    ),
                                  )
                                ],
                              ),
                            ),
                            Expanded(
                              child: Stack(
                                children: [
                                  Container(
                                    decoration: const BoxDecoration(
                                        color: AppColors.mainBackground,
                                        borderRadius: BorderRadius.vertical(
                                            top: Radius.circular(20))),
                                  ),
                                  Positioned(
                                    left: 0,
                                    bottom: 0,
                                    right: 0,
                                    top: 20,
                                    child: NestedScrollView(
                                      headerSliverBuilder:
                                          (BuildContext context,
                                                  bool innerBoxIsScrolled) =>
                                              [
                                        SliverAppBar(
                                          expandedHeight:
                                              (_allHeight + _allTabBarHeight),
                                          pinned: true,
                                          floating: true,
                                          backgroundColor:
                                              AppColors.mainBackground,
                                          // backgroundColor: Colors.transparent,
                                          flexibleSpace: FlexibleSpaceBar(
                                              centerTitle: true,
                                              collapseMode: CollapseMode.pin,
                                              background: Column(
                                                children: [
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
                                  )
                                ],
                              ),
                            )
                          ],
                        );
                      }
                    }
                  },
                )),
          );
        })
      ],
    );
  }

  Future<void> _initPageData() async {
    // 解析物品分类
    final api = BaseNetWork.instance.openapi.getFilterApi();
    try {
      Response<PackListAppModelsSchemasSteamFilterFilterItem> resp =
          await api.topFilter();

      if (resp.data != null && resp.data!.code == 0) {
        List<FilterItem> resourceList = resp.data!.data?.toList() ?? [];
        if (resourceList.isNotEmpty) {
          for (var item in resourceList) {
            final itemName = item.name;
            final itemValue = item.value;
            if (itemName != null && itemValue != null) {
              _typeEntranceData.add(GoodsFilterSectionItem(
                  title: itemName, value: itemValue, icon: item.icon ?? ''));
            }
          }
        }
      }
    } catch (e) {
      Log.d(e);
    }

    // 解析排序选项
    Future<String> filterSortLoadStr = DefaultAssetBundle.of(context)
        .loadString(const $AssetJsonGen().marketHomeFilter);
    // 初始化筛选项信息
    _filterModel = MarketFilterModel(context);
    Future<void> loadFilterData = _filterModel.initData();

    await Future.wait([filterSortLoadStr, loadFilterData]).then((value) {
      try {
        // 排序json字符串
        String sortListJson = value[0] as String;
        List<dynamic> sortListJsonList = json.decode(sortListJson) as List;
        _listSortData = getGoodsFilterSortList(sortListJsonList);
        _tabController =
            TabController(length: _listSortData.length, vsync: this);
      } catch (e) {
        Log.e('筛选类型解析报错 $e');
      }
    });
  }

  // 设置搜索框Controller
  _setTextEditingController() {
    String textValue = "";
    _controller = TextEditingController.fromValue(TextEditingValue(
        // 设置内容
        text: textValue,
        // 保持光标在最后
        selection: TextSelection.fromPosition(TextPosition(
            affinity: TextAffinity.downstream, offset: textValue.length))));
  }

  // 创建AppBar
  AppBar _buildAppBar(BuildContext context, UserModel model) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      foregroundColor: Colors.black,
      title: Text(S.of(context).weaponMall),
      centerTitle: true,
      leadingWidth:
          navBarHeight(context) + (_iconLeftMargin - _iconOtherMargin),
      leading: GestureDetector(
        child: Container(
          padding: EdgeInsets.only(
              left: _iconLeftMargin,
              right: _iconOtherMargin,
              top: _iconOtherMargin,
              bottom: _iconOtherMargin),
          child: ClipOval(
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.fromHex('#FFFFFF', alpha: 0.5),
              ),
              padding: const EdgeInsets.all(0.5),
              child: ClipOval(
                child: NetImage(
                  fit: BoxFit.cover,
                  placeholder: Assets.images.my.defaultAvatar,
                  url: model.avatar,
                ),
              ),
            ),
          ),
        ),
        onTap: () {
          if (UserModel.isLogin()) {
            eventBusUtil.emit(TabBarSelectChangeEvent(TabBarItemType.mine));
          } else {
            NavigatorUtils.pushNamed(context, RouteName.login);
          }
        },
      ),
      actions: <Widget>[
        // buildAppBarActionBtnOffer(context),
        buildAppBarActionBtnMessage(context),
      ],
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
          // 排序筛选项
          Container(
            height: 45,
            width: double.infinity,
            color: Colors.transparent,
            child: Stack(
              children: [
                _initTabItem(),
                Positioned(
                  right: 0,
                  top: 0,
                  bottom: 0,
                  width: 60,
                  child: CustomGestureDetector(
                    onTap: () {
                      showMarketFilterView(filterModel: _filterModel);
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        IconFont(
                          IconNames.icon_screen,
                          size: 12,
                          color: '#666666',
                        ),
                        const SizedBox(
                          width: 16,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // 筛选结果项
          showFilterResult(filterModel: _filterModel)
        ],
      )
    ]);
  }

  /// 初始化每一个tabBar的每一个item ,主要用于[_initTabBar]
  Widget _initTabItem() {
    return Container(
        margin: const EdgeInsets.only(right: 50),
        child: CustomTabBar(
          indicator: const CustomUnderlineTabIndicator(
              insets: EdgeInsets.only(bottom: 16)),
          controller: _tabController,
          onTap: (tab) {
            final item = _listSortData[tab];
            _listModel.setFilterParameterWithOrderBy(item.key);
            EventTrackerMarket.clickMallTabChange(item.key);
          },
          labelStyle: const TextStyle(fontSize: 15, fontWeight: fontWeightBold),
          unselectedLabelStyle:
              const TextStyle(fontSize: 12, fontWeight: fontWeightMedium),
          isScrollable: true,
          tabs: _listSortData.map((e) => Tab(text: e.title)).toList(),
        ));
  }

  /// 创建主体列表
  Widget _buildTabBarView() {
    if (_contentList == null) {
      _listModel = MarketHomeDataListModel(pageName: currentPageName());
      _listModel.belongToCommonFilter = true;
      _contentList = GoodsFilterListView(model: _listModel);
    }
    return _contentList!;
  }

  /// 创建顶部类型入口View
  Widget _buildTopTypeEntranceView() {
    return SizedBox(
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

  // 筛选项更新触发列表刷新
  @override
  void reloadDataWithFilterChanged() {
    final filterParameters = _filterModel.getLastedRequestParameters();
    _listModel.setFilterParameterWithMap(filterParameterMap: filterParameters);
  }

  /// 计算顶部分类入口高度
  double _topTypeEntranceViewHeight() {
    final double itemWidth = (MediaQuery.of(context).size.width -
            _typeEntranceSizeMsg.padding.left -
            _typeEntranceSizeMsg.padding.right -
            (_typeEntranceSizeMsg.crossAxisSpacing *
                (_typeEntranceSizeMsg.crossAxisCount - 1))) /
        _typeEntranceSizeMsg.crossAxisCount;

    // 根据名称高度，重新计算比例
    _typeEntranceSizeMsg.childAspectRatio = itemWidth /
        (itemWidth * _typeEntranceSizeMsg.iconAspectRatio +
            _typeEntranceSizeMsg.contentSpace +
            _typeEntranceSizeMsg.titleHeight);

    final double itemHeight = itemWidth / _typeEntranceSizeMsg.childAspectRatio;
    final int row =
        (_typeEntranceData.length / _typeEntranceSizeMsg.crossAxisCount).ceil();
    // 防止没有数据，计算出负值
    if (row < 1) {
      return 0;
    }
    final resultHeight = _typeEntranceSizeMsg.padding.top +
        _typeEntranceSizeMsg.padding.bottom +
        itemHeight * row +
        _typeEntranceSizeMsg.mainAxisSpacing * (row - 1);
    return resultHeight;
  }

  /// 创建顶部类型入口Item
  Widget _buildEntranceItem(GoodsFilterSectionItem item) {
    return InkWell(
      child: Column(
        children: <Widget>[
          Expanded(
            flex: 2,
            child: NetImage(
              url: item.icon,
              fit: BoxFit.contain,
              fontSize: 12,
            ),
          ),
          SizedBox(
            height: _typeEntranceSizeMsg.titleHeight,
            child: Center(
              child: Text(
                item.title,
                style: const TextStyle(
                    color: AppColors.color666,
                    fontWeight: fontWeightMedium,
                    fontSize: 9,
                    shadows: [
                      // Shadow(
                      //     color: Colors.black,
                      //     offset: Offset(.5, .5),
                      //     blurRadius: 2
                      // )
                    ]),
              ),
            ),
          ),
        ],
      ),
      onTap: () {
        EventTrackerMarket.clickTypeEnterBtn(item.value);
        NavigatorUtils.push(
            context, TypeDetailPageRoute(shortcutsValue: item.value));
      },
    );
  }

  @override
  bool get wantKeepAlive => true;

  @override
  PageNameEnum currentPageName() {
    return PageNameEnum.marketHome;
  }
}

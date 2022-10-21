import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/mixins/user_observer_mixin.dart';
import 'package:cs2go_app/models/error_custom_init.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/login/model/login_data.dart';
import 'package:cs2go_app/pages/market/model/goods_filter_section_item.dart';
import 'package:cs2go_app/pages/market/model/goods_filter_sort.dart';
import 'package:cs2go_app/pages/market/widgets/common_filter_mixin.dart';
import 'package:cs2go_app/pages/market/widgets/goods_filter_list_view.dart';
import 'package:cs2go_app/pages/market/widgets/shopping_mall_header.dart';
import 'package:cs2go_app/pages/market/widgets/want_goods_filter_list.dart';
import 'package:cs2go_app/provider/market_filter_model.dart';
import 'package:cs2go_app/provider/system_message_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/generate_market_sort_filter_utils.dart';
import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/todo_list/system_message_manager.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:cs2go_app/widgets/custom_preferred_size.dart';
import 'package:cs2go_app/widgets/custom_tab_bar/custom_tab_bar.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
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
        CommonFilterMixin,
        UserObserverMixin {
  // 用于页面数据异步初始化
  late Future<void>? _calculation;
  late TextEditingController _controller;

  // 筛选Menu的数据
  List<GoodsFilterSort> _listSortData = [];

  // 当前选中的菜单数据
  GoodsFilterSort? _currentSelectedFilterMenu;
  late GridViewCalculateSizeMsg _typeEntranceSizeMsg;
  final List<GoodsFilterSectionItem> _typeEntranceData = [];

  // 用于主菜单
  late TabController _tabController;

  double _searchBarHeight = 0;

  // 菜单栏高度
  double _menuBarHeight = 38;

  // 用于处理leading Icon的位置
  // final double _iconLeftMargin = Dimens.screenPadding;
  // final double _iconOtherMargin = 10;

  // 整个AppBar展开高度
  late double _allHeight;

  // 整个TabBar展开高度(包括TabBar高度和有筛选标签时的高度)
  late double _allTabBarHeight;

  // 负责主体列表数据及刷新
  late MarketHomeDataListModel _listModel;
  GoodsFilterListView? _contentList;
  late WantGoodsFilterListViewModel _wantListModel;
  WantGoodsFilterListView? _wantContentList;

  // 负责筛选器数据
  late MarketFilterModel _filterModel;

  @override
  onUserLogin(LoginData user) {
    _calculation = _initPageData();
  }

  @override
  void initState() {
    super.initState();

    _wantListModel = WantGoodsFilterListViewModel(pageName: currentPageName());
    _wantListModel.belongToCommonFilter = true;
    _listModel = MarketHomeDataListModel(pageName: currentPageName());
    _listModel.belongToCommonFilter = true;

    // 顶部快捷入口计算相关属性
    _typeEntranceSizeMsg = GridViewCalculateSizeMsg(
        5, 16, 64.customFit, 1.0, const EdgeInsets.fromLTRB(16, 18, 16, 10));
    _typeEntranceSizeMsg.titleHeight = 30.customFit;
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
    return Selector<SystemMessageProvider, SmallHornDataModel?>(
        selector: (_, systemMessage) => systemMessage.smallHornMarket,
        builder: (_, smallHornData, child) {
          return Consumer<UserModel>(builder: (context, model, child) {
            return Theme(
              data: Theme.of(context).copyWith(
                scaffoldBackgroundColor: Colors.transparent,
              ),
              child: Scaffold(
                  body: FutureBuilder(
                future: _calculation,
                builder:
                    (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
                  if (snapshot.connectionState == ConnectionState.none ||
                      snapshot.connectionState == ConnectionState.waiting) {
                    return showPlaceholderLoading(context: context);
                  } else {
                    if (snapshot.hasError) {
                      return _showInitErrorWidget(snapshot.error);
                    } else {
                      _searchBarHeight = navBarHeight(context);
                      // 计算中间筛选TabBar高度
                      _allTabBarHeight = _menuBarHeight;
                      if (_filterModel.selectedItems.isNotEmpty) {
                        _allTabBarHeight += _menuBarHeight;
                      }
                      // 小喇叭高度
                      double smallHornHeight = 0;
                      if (globalSystemMessageProvider.smallHornMarket != null) {
                        smallHornHeight = 50;
                      }
                      // 计算顶部内容区域高度
                      _allHeight = navBarHeight(context) +
                          MediaQuery.of(context).padding.top +
                          _searchBarHeight +
                          smallHornHeight +
                          _topTypeEntranceViewHeight() +
                          _allTabBarHeight;
                      return Stack(
                        children: [
                          NestedScrollView(
                            headerSliverBuilder: (BuildContext context,
                                    bool innerBoxIsScrolled) =>
                                [
                              SliverPersistentHeader(
                                pinned: true,
                                delegate: ShoppingMallHeader(
                                    title: '',
                                    collapsedHeight:
                                        MediaQuery.of(context).padding.top +
                                            navBarHeight(context) +
                                            _allTabBarHeight,
                                    expandedHeight: _allHeight,
                                    paddingTop: 0,
                                    bottom: CustomPreferredSizeWidget(
                                      child: _initTabBar(),
                                      height: _allTabBarHeight,
                                    ),
                                    child: _buildTopTypeEntranceView(),
                                    searchBarHeight: _searchBarHeight,
                                    smallHornHeight: smallHornHeight),
                              )
                            ],
                            body: _buildTabBarView(),
                          )
                        ],
                      );
                    }
                  }
                },
              )),
            );
          });
        });
  }

  Future<void> _initPageData() async {
    // 解析物品分类
    final api = BaseNetWork.instance.openapi.getFilterApi();
    try {
      Response<PackListAppModelsSchemasSteamFilterFilterItem> resp =
          await api.topFilter();

      if (resp.data!.code == 0) {
        if (resp.data != null) {
          List<FilterItem> resourceList = resp.data!.data?.toList() ?? [];
          if (resourceList.isNotEmpty) {
            // 类型数据偶发出现获取两边的情况，可能是多次请求造成，在赋值时清空，防止多次添加
            _typeEntranceData.clear();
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

        // 解析排序选项
        Future<List<GoodsFilterSort>> filterSortLoadStr =
            generateMarketHomeSortFilter();
        // 初始化筛选项信息
        _filterModel = MarketFilterModel(context);
        Future<void> loadFilterData = _filterModel.initData();

        await Future.wait([filterSortLoadStr, loadFilterData]).then((value) {
          try {
            _listSortData = value[0] as List<GoodsFilterSort>;
            _currentSelectedFilterMenu = _listSortData.first;
            _tabController =
                TabController(length: _listSortData.length, vsync: this);
          } catch (e) {
            Log.e('筛选类型解析报错 $e');
          }
        });
      }
    } catch (e) {
      Log.d(e);
      throw ErrorCustomInit(S.current.placeholderErrorMsg);
    }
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

  /**
   * 展示加载错误的Widget
   * error 错误信息
   */
  Widget _showInitErrorWidget(Object? error) {
    String? errorTitle;
    if (error != null && error is ErrorCustomInit) {
      final realError = error;
      errorTitle = realError.message;
    }
    return showPlaceholderError(
        context: context,
        showText: errorTitle,
        onTap: () {
          setState(() {
            _calculation = _initPageData();
          });
        });
  }

  // 创建AppBar
  // AppBar _buildAppBar(BuildContext context, UserModel model) {
  //   return AppBar(
  //     backgroundColor: Colors.transparent,
  //     elevation: 0,
  //     foregroundColor: Colors.black,
  //     title: Text(S.of(context).weaponMall),
  //     centerTitle: true,
  //     leadingWidth:
  //         navBarHeight(context) + (_iconLeftMargin - _iconOtherMargin),
  //     leading: GestureDetector(
  //       child: Container(
  //         padding: EdgeInsets.only(
  //             left: _iconLeftMargin,
  //             right: _iconOtherMargin,
  //             top: _iconOtherMargin,
  //             bottom: _iconOtherMargin),
  //         child: ClipOval(
  //           child: Container(
  //             decoration: BoxDecoration(
  //               color: AppColors.fromHex('#FFFFFF', alpha: 0.5),
  //             ),
  //             padding: const EdgeInsets.all(0.5),
  //             child: ClipOval(
  //               child: NetImage(
  //                 fit: BoxFit.cover,
  //                 placeholder: Assets.images.my.defaultAvatar,
  //                 url: model.avatar,
  //               ),
  //             ),
  //           ),
  //         ),
  //       ),
  //       onTap: () {
  //         if (UserModel.isLogin()) {
  //           eventBusUtil.emit(TabBarSelectChangeEvent(RouteName.myselfTab));
  //         } else {
  //           NavigatorUtils.pushNamed(context, RouteName.login);
  //         }
  //       },
  //     ),
  //     actions: <Widget>[
  //       // buildAppBarActionBtnOffer(context),
  //       buildAppBarActionBtnMessage(context),
  //     ],
  //   );
  // }

  /// 初始化tab Menu
  /// 这个Widget 可用于bottom以及center中部菜单
  /// 可用于 [appBar]的[bottom]
  /// 可用于[body]的item
  Widget _initTabBar() {
    return Container(
      decoration: BoxDecoration(
          color: AppColors.mainBackground,
          border: Border(
            bottom: BorderSide(
              width: 0.5, //宽度
              color: AppColors.dividingGrayLine, //边框颜色
            ),
          )),
      child: Stack(alignment: Alignment.center, children: <Widget>[
        Column(
          children: [
            // 排序筛选项
            Container(
              height: _menuBarHeight,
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
            showFilterResult(
                filterModel: _filterModel, menuHeight: _menuBarHeight)
          ],
        )
      ]),
    );
  }

  /// 初始化每一个tabBar的每一个item ,主要用于[_initTabBar]
  Widget _initTabItem() {
    return Container(
        margin: const EdgeInsets.only(right: 50),
        child: CustomTabBar(
          controller: _tabController,
          onTap: (tab) {
            final item = _listSortData[tab];
            setState(() {
              _currentSelectedFilterMenu = item;
              if (_currentSelectedFilterMenu != null) {
                if (_currentSelectedFilterMenu!.key == MarketHomeWantMenu) {
                  // 这个列表传了也没有，只是起到触发刷新的功能
                  _wantListModel.setFilterParameterWithOrderBy(item.key);
                } else {
                  _listModel.setFilterParameterWithOrderBy(item.key);
                }
              }
            });
            EventTrackerMarket.clickMallTabChange(item.key);
          },
          isScrollable: true,
          tabs: _listSortData.map((e) => Tab(text: e.title)).toList(),
        ));
  }

  /// 创建主体列表
  Widget _buildTabBarView() {
    if (_currentSelectedFilterMenu == null) {
      return Container();
    } else if (_currentSelectedFilterMenu!.key == MarketHomeWantMenu) {
      if (_wantContentList == null) {
        // _wantListModel =
        //     WantGoodsFilterListViewModel(pageName: currentPageName());
        // _wantListModel.belongToCommonFilter = true;
        // _listModel = MarketHomeDataListModel(pageName: currentPageName());
        // _listModel.belongToCommonFilter = true;
        _wantContentList = WantGoodsFilterListView(
          model: _wantListModel,
          paddingTap: 8,
        );
      }
      return _wantContentList!;
    } else {
      if (_contentList == null) {
        // _listModel = MarketHomeDataListModel(pageName: currentPageName());
        // _listModel.belongToCommonFilter = true;
        _contentList = GoodsFilterListView(
          model: _listModel,
          paddingTap: 8,
        );
      }
      return _contentList!;
    }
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
    _filterModel.getLastedRequestParameters().then((filterParameters) {
      _listModel.setFilterParameterWithMap(
          filterParameterMap: filterParameters);
      _wantListModel.setFilterParameterWithMap(
          filterParameterMap: filterParameters);
    });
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
            ),
          ),
          SizedBox(
            height: _typeEntranceSizeMsg.contentSpace,
          ),
          SizedBox(
            height: _typeEntranceSizeMsg.titleHeight,
            child: Center(
              child: Text(
                item.title,
                style: TextStyle(
                  color: AppColors.color666,
                  fontSize: 20.customFit,
                ),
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

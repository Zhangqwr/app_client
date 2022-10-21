import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/mixins/user_observer_mixin.dart';
import 'package:cs2go_app/models/error_custom_init.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/login/model/login_data.dart';
import 'package:cs2go_app/pages/market/model/goods_filter_section_item.dart';
import 'package:cs2go_app/pages/market/model/goods_filter_sort.dart';
import 'package:cs2go_app/pages/market/widgets/common_filter_mixin.dart';
import 'package:cs2go_app/pages/section/widgets/trend_filter_list_view.dart';
import 'package:cs2go_app/pages/section/widgets/section_header.dart';
import 'package:cs2go_app/provider/market_filter_model.dart';
import 'package:cs2go_app/provider/system_message_model.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/generate_trend_rank_sort_filter_utils.dart';
import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/string_util.dart';
import 'package:cs2go_app/utils/todo_list/system_message_manager.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:cs2go_app/widgets/custom_preferred_size.dart';
import 'package:cs2go_app/widgets/custom_tab_bar/custom_tab_bar.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

/// 趋势排行页面
class TrendRank extends StatefulWidget {
  const TrendRank({Key? key}) : super(key: key);

  @override
  _TrendRankState createState() => _TrendRankState();
}

class _TrendRankState extends State<TrendRank>
    with
        AutomaticKeepAliveClientMixin,
        TickerProviderStateMixin,
        CommonFilterMixin,
        UserObserverMixin {
  // 用于页面数据异步初始化
  late Future<void>? _calculation;

  // 筛选Menu的数据
  List<GoodsFilterSort> _listSortData = [];

  // 当前选中的菜单数据
  GoodsFilterSort? _currentSelectedFilterMenu;
  final List<GoodsFilterSectionItem> _typeEntranceData = [];

  // 用于主菜单
  late TabController _tabController;

  // 菜单栏高度
  double _menuBarHeight = 38;

  // 整个AppBar展开高度
  late double _allHeight;

  // 整个TabBar展开高度(包括TabBar高度和有筛选标签时的高度)
  late double _allTabBarHeight;

  // 负责主体列表数据及刷新
  late TrendRankDataListModel _listModel;
  TrendRankFilterListView? _contentList;

  // 负责筛选器数据
  late MarketFilterModel _filterModel;
  final String backgroundImg =
      "https://cs2go-thai.oss-cn-hongkong.aliyuncs.com/images/banners/Ranking_pic.png";

  @override
  onUserLogin(LoginData user) {
    _calculation = _initPageData();
  }

  @override
  void initState() {
    super.initState();
    _listModel = TrendRankDataListModel(pageName: currentPageName());
    _listModel.belongToCommonFilter = true;

    _calculation = _initPageData();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Selector<SystemMessageProvider, SmallHornDataModel?>(
        selector: (_, systemMessage) => systemMessage.smallHornMarket,
        builder: (_, smallHornData, child) {
          return Consumer<UserModel>(builder: (context, model, child) {
            return Scaffold(
                body: FutureBuilder(
              future: _calculation,
              builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
                if (snapshot.connectionState == ConnectionState.none ||
                    snapshot.connectionState == ConnectionState.waiting) {
                  return showPlaceholderLoading(context: context);
                } else {
                  if (snapshot.hasError) {
                    return _showInitErrorWidget(snapshot.error);
                  } else {
                    // 计算中间筛选TabBar高度
                    _allTabBarHeight = _menuBarHeight;
                    if (_filterModel.selectedItems.isNotEmpty) {
                      _allTabBarHeight += _menuBarHeight;
                    }

                    final imageHeight =
                        MediaQuery.of(context).size.width * (208.0 / 375.0);
                    // 计算顶部内容区域高度
                    _allHeight = imageHeight + _allTabBarHeight;
                    print(imageHeight);
                    return Stack(
                      children: [
                        NestedScrollView(
                          headerSliverBuilder:
                              (BuildContext context, bool innerBoxIsScrolled) =>
                                  [
                            SliverPersistentHeader(
                              pinned: true,
                              delegate: SectionHeader(
                                title: strToI10n('trendRank'),
                                collapsedHeight:
                                    MediaQuery.of(context).padding.top +
                                        navBarHeight(context) +
                                        _allTabBarHeight,
                                expandedHeight: _allHeight,
                                imagePaddingBottom: _allTabBarHeight,
                                paddingTop: 0,
                                bottom: CustomPreferredSizeWidget(
                                  child: _initTabBar(),
                                  height: _allTabBarHeight,
                                ),
                                backgroundImg: Assets
                                    .images.section.rankingPic.toImageProvider,
                              ),
                            )
                          ],
                          body: _buildTabBarView(),
                        )
                      ],
                    );
                  }
                }
              },
            ));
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
            generateTrendRankSortFilter();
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

  /// 初始化tab Menu
  /// 这个Widget 可用于bottom以及center中部菜单
  /// 可用于 [appBar]的[bottom]
  /// 可用于[body]的item
  Widget _initTabBar() {
    return Container(
      decoration: BoxDecoration(
          color: AppColors.colorFFF,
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
                _listModel.setFilterParameterWithOrderBy(item.key);
              }
            });
            EventTrackerSection.clickCommonTabChange(context, item.key);
          },
          isScrollable: true,
          tabs: _listSortData.map((e) => Tab(text: e.title)).toList(),
        ));
  }

  /// 创建主体列表
  Widget _buildTabBarView() {
    if (_currentSelectedFilterMenu == null) {
      return Container();
    } else {
      if (_contentList == null) {
        _contentList = TrendRankFilterListView(
          backgroundColor: AppColors.colorFFF,
          model: _listModel,
          menuKey: _currentSelectedFilterMenu?.key,
          paddingTap: 16,
        );
      }
      return _contentList!;
    }
  }

  // 筛选项更新触发列表刷新
  @override
  void reloadDataWithFilterChanged() {
    _filterModel.getLastedRequestParameters().then((filterParameters) {
      _listModel.setFilterParameterWithMap(
          filterParameterMap: filterParameters);
    });
  }

  @override
  bool get wantKeepAlive => true;

  @override
  PageNameEnum currentPageName() {
    return PageNameEnum.marketHome;
  }
}

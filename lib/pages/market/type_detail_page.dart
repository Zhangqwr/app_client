import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/models/error_custom_init.dart';
import 'package:cs2go_app/pages/market/model/goods_filter_sort.dart';
import 'package:cs2go_app/pages/market/widgets/common_filter_mixin.dart';
import 'package:cs2go_app/pages/market/widgets/goods_filter_list_view.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/provider/market_filter_model.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/generate_market_sort_filter_utils.dart';
import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:cs2go_app/widgets/custom_preferred_size.dart';
import 'package:cs2go_app/widgets/custom_tab_bar/custom_tab_bar.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

import 'model/gridview_calculate_size_msg.dart';

/// 物品分类详情页面
class TypeDetailPage extends StatefulWidget {
  const TypeDetailPage(
      {Key? key, @QueryParam("name") required this.shortcutsValue})
      : super(key: key);
  final String? shortcutsValue;

  @override
  _TypeDetailPageState createState() => _TypeDetailPageState();
}

class _TypeDetailPageState extends State<TypeDetailPage>
    with TickerProviderStateMixin, CommonFilterMixin {
  // 用于页面数据异步初始化
  late Future<void>? _calculation;

  // 数据初始化成功（成功后才能进行搜索等操作）
  bool initializeSuc = false;
  late TextEditingController _textFieldController;
  List<GoodsFilterSort> _listSortData = [];
  ScrollController gridViewController = ScrollController();

  // 菜单高度
  final double tabMenuHeight = 45;

  // 筛选结果高度
  final double filterResultMenuHeight = 40;
  final double _typeEntranceItemWidth = 134.customFit;
  final _typeEntranceSizeMsg = GridViewCalculateSizeMsg(
      1, 0, 6, 1.0, EdgeInsets.fromLTRB(10.customFit, 10, 10.customFit, 10));

  // 用于主菜单
  TabController? _tabController;

  double _searchBarHeight = kToolbarHeight;

  // 整个AppBar展开高度
  late double _allHeight;

  // 整个TabBar展开高度(包括TabBar高度和有筛选标签时的高度)
  late double _allTabBarHeight;

  // 负责主体列表数据及刷新
  MarketHomeDataListModel? _listModel;
  GoodsFilterListView? _contentList;

  // 负责筛选器数据
  late MarketFilterModel _filterModel;

  @override
  void initState() {
    super.initState();

    // 页面进入打点
    EventTrackerType.enterMallTypePage(widget.shortcutsValue);

    _setTextEditingController();
    // 先初始化，可能需要页面初始化的数据，进行网络请求（筛选参数）
    _listModel = MarketHomeDataListModel(pageName: currentPageName());
    _listModel?.belongToCommonFilter = true;
    _calculation = _initPageData();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _tabController?.dispose();
    gridViewController.dispose();
    _textFieldController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _searchBarHeight = navBarHeight(context);
    return Scaffold(
        body: Column(
      children: <Widget>[
        Container(
          color: AppColors.colorFFF,
          padding: EdgeInsets.only(top: duPaddingTop(context)),
          child: SearchWidget(
            searchHeight: _searchBarHeight,
            allowEditing: true,
            controller: _textFieldController,
            textInputAction: TextInputAction.done,
            onValueChangedCallBack: (value) {
              _searchByKeyWord();
            },
            onBtnClick: (value) {
              Navigator.pop(context);
            },
            onSubmitted: (value) {
              // _searchByKeyWord();
            },
          ),
        ),
        FutureBuilder(
          future: _calculation,
          builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
            if (snapshot.connectionState == ConnectionState.none ||
                snapshot.connectionState == ConnectionState.waiting) {
              return Expanded(
                child: showPlaceholderLoading(context: context),
              );
            } else {
              if (snapshot.hasError) {
                if (snapshot.error is ErrorCustomInit) {
                  final error = snapshot.error as ErrorCustomInit;
                  return Expanded(
                    child: showPlaceholderInvalidData(
                        context: context, showText: error.message),
                  );
                }
                return Expanded(
                  child: showPlaceholderError(
                      context: context,
                      onTap: () {
                        setState(() {
                          _calculation = _initPageData();
                        });
                      }),
                );
              } else {
                // 计算顶部内容区域高度(如果内容没有初始化出来，不显示高度)
                _allHeight = _filterModel.relationItems.isNotEmpty
                    ? _topTypeEntranceViewHeight()
                    : 0;
                // 计算中间筛选TabBar高度
                _allTabBarHeight = tabMenuHeight;
                _allTabBarHeight += 1; // 分割线
                if (_filterModel.selectedItems.isNotEmpty) {
                  _allTabBarHeight += filterResultMenuHeight;
                }

                return Expanded(
                    child: NestedScrollView(
                  headerSliverBuilder:
                      (BuildContext context, bool innerBoxIsScrolled) => [
                    SliverAppBar(
                      primary: false,
                      automaticallyImplyLeading: false,
                      expandedHeight: (_allHeight + _allTabBarHeight),
                      pinned: true,
                      floating: true,
                      flexibleSpace: FlexibleSpaceBar(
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
                ));
              }
            }
          },
        )
      ],
    ));
  }

  Future<void> _initPageData() async {
    if (widget.shortcutsValue != null) {
      // 解析排序选项
      Future<List<GoodsFilterSort>> filterSortLoadStr =
          generateMarketTypePageSortFilter();

      // 初始化筛选器数据
      _filterModel =
          MarketFilterModel(context, initialValue: widget.shortcutsValue);
      Future<void> loadFilterData = _filterModel.initData();

      await Future.wait([filterSortLoadStr, loadFilterData]).then((value) {
        try {
          _listSortData = value[0] as List<GoodsFilterSort>;
          _tabController =
              TabController(length: _listSortData.length, vsync: this);
          // 给接口请求更新筛选参数，不进行刷新
          reloadDataWithFilterChangedCustom(unRefresh: true);
          initializeSuc = true;

          // 布局完成，更新到选中位置
          WidgetsBinding.instance.addPostFrameCallback((callback) {
            topFilterScrollToTargetItem(false);
          });
        } catch (e) {
          Log.e('筛选类型解析报错 $e');
          throw ErrorCustomInit(S.current.placeholderInvalidDataMsg);
        }
      });
    } else {
      throw ErrorCustomInit(S.current.placeholderInvalidDataMsg);
    }
  }

  _setTextEditingController() {
    String textValue = "";
    _textFieldController = TextEditingController.fromValue(TextEditingValue(
        // 设置内容
        text: textValue,
        // 保持光标在最后
        selection: TextSelection.fromPosition(TextPosition(
            affinity: TextAffinity.downstream, offset: textValue.length))));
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
            height: tabMenuHeight,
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
          const Divider(
            height: 1,
          ),
          // 筛选结果项
          showFilterResult(
              filterModel: _filterModel, menuHeight: filterResultMenuHeight)
        ],
      )
    ]);
  }

  /// 初始化每一个tabBar的每一个item ,主要用于[_initTabBar]
  Widget _initTabItem() {
    return Container(
        margin: const EdgeInsets.only(right: 50),
        child: CustomTabBar(
          controller: _tabController,
          onTap: (tab) {
            final item = _listSortData[tab];
            _listModel?.setFilterParameterWithOrderBy(item.key);
            EventTrackerType.clickMallTypeTabChange(item.key);
          },
          isScrollable: true,
          tabs: _listSortData.map((e) => Tab(text: e.title)).toList(),
        ));
  }

  /// 创建主体列表
  Widget _buildTabBarView() {
    _contentList ??= GoodsFilterListView(
      model: _listModel!,
      paddingTap: 8,
    );
    return _contentList!;
  }

  /// 创建顶部类型入口View
  Widget _buildTopTypeEntranceView() {
    return Visibility(
      visible: _filterModel.relationItems.isNotEmpty,
      child: SizedBox(
          height: _topTypeEntranceViewHeight(),
          child: MasonryGridView.count(
            controller: gridViewController,
            padding: _typeEntranceSizeMsg.padding,
            itemCount: _filterModel.relationItems.length,
            scrollDirection: Axis.horizontal,
            crossAxisCount: _typeEntranceSizeMsg.crossAxisCount,
            mainAxisSpacing: _typeEntranceSizeMsg.mainAxisSpacing,
            crossAxisSpacing: _typeEntranceSizeMsg.crossAxisSpacing,
            // 交叉轴间距
            itemBuilder: (context, index) {
              return _buildEntranceItem(index);
            },
          )),
    );
  }

  /// 创建顶部类型入口Item
  Widget _buildEntranceItem(int index) {
    final itemModel = _filterModel.relationItems[index];
    final selected = itemModel.selected == true;
    final iconBaseWidth = 96.customFit;
    return InkWell(
      onTap: () {
        var hadSelected = false;
        for (var element in _filterModel.relationItems) {
          if (element.selected == true) {
            if (itemModel.value == element.value) {
              hadSelected = true;
            }
            break;
          }
        }
        if (hadSelected) {
          return;
        }
        EventTrackerType.clickMallTypePageTopFilter(itemModel.value);
        final selectedValue =
            _filterModel.changeItemSelectedByValue(itemModel.value);
        Log.d(itemModel.value + "-----" + (selectedValue ?? ''));
        if (selectedValue != null) {
          setState(() {
            reloadDataWithFilterChangedCustom();
          });
        }
        topFilterScrollToTargetItem(true);
        // Log.d("点击${itemModel.title}");
      },
      child: SizedBox(
          width: _typeEntranceItemWidth,
          height: double.infinity,
          child: Column(
            children: [
              Container(
                width: iconBaseWidth,
                height: iconBaseWidth,
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: selected
                          ? [
                              AppColors.fromHex('#FF6B10', alpha: 0.15),
                              AppColors.fromHex('#FD9A30', alpha: 0.15)
                            ]
                          : [AppColors.colorF5, AppColors.colorFFF]),
                  borderRadius: BorderRadius.circular(iconBaseWidth * 0.5),
                ),
                child: NetImage(
                  url: itemModel.icon,
                  fit: BoxFit.contain,
                ),
              ),
              SizedBox(
                height: _typeEntranceItemWidth - iconBaseWidth,
                width: _typeEntranceItemWidth - 4,
                child: Center(
                  child: Text(
                    itemModel.title,
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: selected
                            ? AppColors.primaryYellow
                            : AppColors.color666,
                        fontSize: 22.customFit),
                  ),
                ),
              ),
            ],
          )),
    );
  }

  // 筛选项更新触发列表刷新
  @override
  void reloadDataWithFilterChanged() {
    reloadDataWithFilterChangedCustom();
  }

  // 筛选项更新触发列表刷新
  void reloadDataWithFilterChangedCustom({bool? unRefresh}) {
    _filterModel.getLastedRequestParameters().then((filterParameters) {
      _listModel?.setFilterParameterWithMap(
          filterParameterMap: filterParameters, unRefresh: unRefresh);
    });
  }

  /// 计算顶部分类入口高度
  double _topTypeEntranceViewHeight() {
    final resultHeight = _typeEntranceSizeMsg.padding.top +
        _typeEntranceSizeMsg.padding.bottom +
        _typeEntranceItemWidth;
    return resultHeight;
  }

  /// 通过关键字搜索
  void _searchByKeyWord() {
    if (!initializeSuc) {
      return;
    }
    _listModel?.setFilterParameterWithKeyWord(_textFieldController.text);
  }

  /// 顶部筛选项滚动至目标位置
  /// 是否添加动画
  void topFilterScrollToTargetItem(bool animation) {
    var selectedIndex = 0;
    for (int i = 0; i < _filterModel.relationItems.length; i++) {
      final item = _filterModel.relationItems[i];
      if (item.selected == true) {
        selectedIndex = i;
        break;
      }
    }

    // 顶部筛选项视图宽度
    final viewWidth = MediaQuery.of(context).size.width;
    // 最大有效偏移量
    final maxOffset =
        _typeEntranceItemWidth * _filterModel.relationItems.length +
            _typeEntranceSizeMsg.mainAxisSpacing *
                (_filterModel.relationItems.length - 1) +
            _typeEntranceSizeMsg.padding.left +
            _typeEntranceSizeMsg.padding.right -
            viewWidth;
    var listOffset = _typeEntranceSizeMsg.padding.left +
        (_typeEntranceItemWidth + _typeEntranceSizeMsg.mainAxisSpacing) *
            selectedIndex;
    listOffset += _typeEntranceItemWidth * 0.5;
    listOffset -= viewWidth * 0.5;
    listOffset < 0 ? listOffset = 0 : listOffset = listOffset;
    listOffset > maxOffset ? listOffset = maxOffset : listOffset = listOffset;
    // Log.d("总长" + maxOffset.toString() + "偏移" + listOffset.toString());
    if (animation) {
      gridViewController.animateTo(listOffset,
          duration: const Duration(milliseconds: 250), curve: Curves.ease);
    } else {
      gridViewController.jumpTo(listOffset);
    }
  }

  @override
  PageNameEnum currentPageName() {
    return PageNameEnum.marketTypeDetail;
  }
}

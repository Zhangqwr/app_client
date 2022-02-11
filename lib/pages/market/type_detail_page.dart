import 'dart:convert';

import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/market/model/goods_entrance.dart';
import 'package:cs2go_app/pages/market/model/goods_filter_sort.dart';
import 'package:cs2go_app/pages/market/model/goods_level_first.dart';
import 'package:cs2go_app/pages/market/model/goods_level_second.dart';
import 'package:cs2go_app/pages/market/widgets/filter_result.dart';
import 'package:cs2go_app/pages/market/widgets/goods_filter_list_view.dart';
import 'package:cs2go_app/pages/market/widgets/market_filter.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/provider/market_filter_model.dart';
import 'package:cs2go_app/utils/load_local_json_file.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/custom_preferred_size.dart';
import 'package:cs2go_app/widgets/custom_tab_bar/custom_tab_bar.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

import 'model/goods_filter_section_item.dart';
import 'model/gridview_calculate_size_msg.dart';

/// 物品分类详情页面
class TypeDetailPage extends StatefulWidget {
  TypeDetailPage({Key? key, required this.shortcutsValue}) : super(key: key);
  final String shortcutsValue;

  @override
  _TypeDetailPageState createState() => _TypeDetailPageState();
}

class _TypeDetailPageState extends State<TypeDetailPage>
    with TickerProviderStateMixin {
  // 用于页面数据异步初始化
  late Future<void>? _calculation;

  // 数据初始化成功（成功后才能进行搜索等操作）
  bool initializeSuc = false;
  late TextEditingController _textFieldController;
  List<GoodsFilterSort> _listSortData = [];
  ScrollController? gridViewController;
  final double _typeEntranceItemWidth = 60;
  final _typeEntranceSizeMsg = GridViewCalculateSizeMsg(
      1, 6, 6, 1.0, EdgeInsets.fromLTRB(16, 10, 16, 10));

  // 当前选中的关键字value
  late String _currentSelectedKeyValue;

  // 顶部筛选入口数据
  List<GoodsLevelSecond> _typeEntranceData = [];

  // 用于主菜单
  late TabController _tabController;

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
    // TODO: implement initState
    super.initState();

    _setTextEditingController();
    // 先初始化，可能需要页面初始化的数据，进行网络请求（筛选参数）
    _listModel = MarketHomeDataListModel();
    _calculation = _initPageData();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _tabController.dispose();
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
          padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
          child: Container(
            child: SearchWidget(
              searchHeight: _searchBarHeight,
              allowEditing: true,
              controller: _textFieldController,
              onValueChangedCallBack: (value) {
                setState(() {
                  if (value == '') {}
                });
                if (value == '') {
                  _textFieldController.text = '';
                } else {
                  _getSearchTips();
                }
              },
              onBtnClick: (value) {
                Navigator.pop(context);
              },
              onSubmitted: (value) {
                _searchByKeyWord();
              },
            ),
          ),
        ),
        FutureBuilder(
          future: _calculation,
          builder: (BuildContext context, AsyncSnapshot snapshot) {
            if (snapshot.connectionState == ConnectionState.none ||
                snapshot.connectionState == ConnectionState.waiting) {
              return Expanded(
                child: Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primaryYellow,
                  ),
                ),
              );
            } else {
              if (snapshot.hasError) {
                return Expanded(
                  child: Center(
                    child: Text('页面初始化错误'),
                  ),
                );
              } else {
                // 计算顶部内容区域高度
                _allHeight = _topTypeEntranceViewHeight();
                // 计算中间筛选TabBar高度
                _allTabBarHeight = 45;
                if (_filterModel.selectedItems.length > 0) {
                  _allTabBarHeight += 45;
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
    // 解析武器列表
    gridViewController = ScrollController(initialScrollOffset: 0);
    _currentSelectedKeyValue = widget.shortcutsValue;
    Future<List<GoodsLevelFirst>> typeLoadStr =
        LoadLocalJsonFile.loadGoodsList(context);

    // 解析排序选项
    Future<String> filterSortLoadStr = DefaultAssetBundle.of(context)
        .loadString($AssetJsonGen().marketTypeDetailFilter);

    // 初始化筛选器数据
    _filterModel =
        MarketFilterModel(context, initialValue: widget.shortcutsValue);
    Future<void> loadFilterData = _filterModel.initData();

    await Future.wait([typeLoadStr, filterSortLoadStr, loadFilterData])
        .then((value) {
      // 二级物品分类
      List<GoodsLevelFirst> typeListJson = value[0] as List<GoodsLevelFirst>;
      // 排序json字符串
      String sortListJson = value[1] as String;
      for (final levelFirst in typeListJson) {
        if (levelFirst.list != null) {
          final resultList = levelFirst.list!
              .where((element) => element.value == widget.shortcutsValue);
          if (resultList.length > 0) {
            _typeEntranceData.addAll(levelFirst.list!);
            break;
          }
        }
      }
      _listSortData = getGoodsFilterSortList(json.decode(sortListJson));
      _tabController = TabController(length: _listSortData.length, vsync: this);
      // 给接口请求更新筛选参数，不进行刷新
      reloadDataWithFilterChanged(unRefresh: true);
      initializeSuc = true;
    });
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
            height: 45,
            width: double.infinity,
            color: Colors.transparent,
            child: Stack(
              children: [
                _initTabItem(),
                // Positioned(
                //   width: 20,
                //   right: 50,
                //   top: 0,
                //   bottom: 0,
                //   child: Container(
                //     decoration: BoxDecoration(
                //       gradient: LinearGradient(
                //         begin: Alignment.centerLeft,
                //         end: Alignment.centerRight,
                //         colors: [
                //           Color(0xB3FFFFFF),
                //           Colors.white,
                //         ],
                //       ),
                //     ),
                //   ),
                // ),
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
          // 筛选结果项
          _filterModel.selectedItems.length > 0
              ? FilterResult(
                  filterModel: _filterModel,
                  onResetMethod: () {
                    setState(() {
                      _filterModel.resetAllSelected();
                      reloadDataWithFilterChanged();
                    });
                  },
                  onClickFilterResultClick: (GoodsFilterSectionItem model) {
                    setState(() {
                      _filterModel.changeItemSelected(model);
                      reloadDataWithFilterChanged();
                    });
                  },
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
        child: CustomTabBar(
          controller: _tabController,
          onTap: (tab) {
            final item = _listSortData[tab];
            _listModel?.setFilterParameterWithOrderBy(item.key);
          },
          labelStyle: TextStyle(fontSize: 15, fontWeight: fontWeightBold),
          unselectedLabelStyle:
              TextStyle(fontSize: 12, fontWeight: fontWeightMedium),
          isScrollable: true,
          tabs: _listSortData.map((e) => Tab(text: e.title)).toList(),
        ));
  }

  /// 创建主体列表
  Widget _buildTabBarView() {
    if (_contentList == null) {
      _contentList = GoodsFilterListView(model: _listModel!);
    }
    return _contentList!;
  }

  /// 创建顶部类型入口View
  Widget _buildTopTypeEntranceView() {
    return Container(
        height: _topTypeEntranceViewHeight(),
        child: MasonryGridView.count(
          controller: gridViewController,
          padding: _typeEntranceSizeMsg.padding,
          itemCount: _typeEntranceData.length,
          scrollDirection: Axis.horizontal,
          crossAxisCount: _typeEntranceSizeMsg.crossAxisCount,
          mainAxisSpacing: _typeEntranceSizeMsg.mainAxisSpacing,
          crossAxisSpacing: _typeEntranceSizeMsg.crossAxisSpacing,
          // 交叉轴间距
          itemBuilder: (context, index) {
            final itemModel = _typeEntranceData[index];
            final selected = itemModel.value == _currentSelectedKeyValue;

            return GestureDetector(
              onTap: () {
                final selectedValue =
                    _filterModel.changeItemSelectedByValue(itemModel.value);
                if (selectedValue != null) {
                  setState(() {
                    _currentSelectedKeyValue = selectedValue;
                    reloadDataWithFilterChanged();
                  });
                }
                // print("点击${itemModel.title}");
                // gridViewController?.animateTo(200,
                //     duration: Duration(milliseconds: 250), curve: Curves.ease);
              },
              child: Container(
                  width: _typeEntranceItemWidth,
                  height: double.infinity,
                  decoration: BoxDecoration(
                    color: selected ? Colors.white : Colours.ADColor("#F3F4F4"),
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(
                      color: selected
                          ? AppColors.primaryYellow
                          : Colors.transparent,
                      width: 0.5,
                      style: BorderStyle.solid,
                    ),
                  ),
                  child: Column(
                    children: [
                      NetImage(
                        width: _typeEntranceItemWidth,
                        height: _typeEntranceItemWidth - 20,
                        url: itemModel.icon,
                        fit: BoxFit.contain,
                        fontSize: 12,
                      ),
                      Container(
                        height: 12,
                        child: Text(
                          '${itemModel.title}',
                          softWrap: false,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: selected
                                  ? AppColors.primaryYellow
                                  : Colours.ADColor("#797D82"),
                              fontSize: 9),
                        ),
                      ),
                    ],
                  )),
            );
          },
        ));
  }

  // 筛选项更新触发列表刷新
  void reloadDataWithFilterChanged({bool? unRefresh}) {
    final filterParameters = _filterModel.getLastedRequestParameters();
    _listModel?.setFilterParameterWithMap(
        filterParameterMap: filterParameters, unRefresh: unRefresh);
  }

  /// 计算顶部分类入口高度
  double _topTypeEntranceViewHeight() {
    final resultHeight = _typeEntranceSizeMsg.padding.top +
        _typeEntranceSizeMsg.padding.bottom +
        _typeEntranceItemWidth;
    return resultHeight;
  }

  /// 创建顶部类型入口Item
  Widget _buildEntranceItem(GoodsEntrance item) {
    return GestureDetector(
      child: Container(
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
  }

  /// 获取关联搜索结果
  void _getSearchTips() async {
    if (!initializeSuc) {
      return;
    }
  }

  /// 通过关键字搜索
  void _searchByKeyWord() {
    if (!initializeSuc) {
      return;
    }
    _listModel?.setFilterParameterWithKeyWord(_textFieldController.text);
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
                setState(() {
                  // 筛选顶部选中的关键字
                  outerLoop:
                  for (final filterItem in _typeEntranceData) {
                    for (final item in _filterModel.selectedItems) {
                      if (filterItem.value == item.value) {
                        _currentSelectedKeyValue = filterItem.value;
                        continue outerLoop;
                      }
                    }
                  }
                  reloadDataWithFilterChanged();
                });
              });
        });
  }
}

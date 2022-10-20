
import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/mixins/user_observer_mixin.dart';
import 'package:cs2go_app/models/error_custom_init.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/login/model/login_data.dart';
import 'package:cs2go_app/pages/market/model/goods_filter_section_item.dart';
import 'package:cs2go_app/pages/market/model/goods_filter_sort.dart';
import 'package:cs2go_app/pages/market/widgets/common_filter_mixin.dart';
import 'package:cs2go_app/pages/section/widgets/section_header.dart';
import 'package:cs2go_app/pages/section/widgets/suit_list_view.dart';
import 'package:cs2go_app/provider/system_message_model.dart';
import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/string_util.dart';
import 'package:cs2go_app/utils/todo_list/system_message_manager.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import '../market/model/gridview_calculate_size_msg.dart';

class SuitPage extends StatefulWidget {
  const SuitPage({Key? key}) : super(key: key);

  @override
  _SuitPageState createState() => _SuitPageState();
}

class _SuitPageState extends State<SuitPage>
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

  // 整个AppBar展开高度
  late double _allHeight;

  // 整个TabBar展开高度(包括TabBar高度和有筛选标签时的高度)
  late double _allTabBarHeight;

  // 负责主体列表数据及刷新
  late SuitDataListModel _listModel;
  GoodsFilterListView? _contentList;

  @override
  onUserLogin(LoginData user) {
    _calculation = _initPageData();
  }

  @override
  void initState() {
    super.initState();
    _listModel = SuitDataListModel(pageName: currentPageName());
    _listModel.belongToCommonFilter = true;

    // 顶部快捷入口计算相关属性
    _typeEntranceSizeMsg = GridViewCalculateSizeMsg(
        5, 16, 64.customFit, 1.0, const EdgeInsets.fromLTRB(16, 18, 16, 10));
    _typeEntranceSizeMsg.titleHeight = 30.customFit;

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
                          _allTabBarHeight += _menuBarHeight;
                          // 计算顶部内容区域高度
                          _allHeight = navBarHeight(context) +
                              MediaQuery.of(context).padding.top +
                              _searchBarHeight +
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
                                    delegate: SectionHeader(
                                        title: strToI10n('recommendSection'),
                                        backgroundImg: Assets.images.section.recommendPic.toImageProvider,
                                        collapsedHeight:
                                        MediaQuery.of(context).padding.top +
                                            navBarHeight(context) +
                                            _allTabBarHeight,
                                        expandedHeight: _allHeight,
                                        paddingTop: 0),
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



  /// 创建主体列表
  Widget _buildTabBarView() {
      if (_contentList == null) {
        _contentList = GoodsFilterListView(
          model: _listModel,
          paddingTap: 8,
        );
      }
      return _contentList!;
  }

  // 筛选项更新触发列表刷新
  @override
  void reloadDataWithFilterChanged() {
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

  @override
  bool get wantKeepAlive => true;

  @override
  PageNameEnum currentPageName() {
    return PageNameEnum.marketHome;
  }
}

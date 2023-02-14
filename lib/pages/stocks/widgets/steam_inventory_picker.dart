import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/constants/business_type.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/events/hidden_overlay_event.dart';
import 'package:cs2go_app/events/offline_selling_event.dart';
import 'package:cs2go_app/events/online_selling_event.dart';
import 'package:cs2go_app/extensions/build_context.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/mixins/game_select_state_mixin.dart';
import 'package:cs2go_app/mixins/user_observer_mixin.dart';
import 'package:cs2go_app/pages/login/model/login_data.dart';
import 'package:cs2go_app/pages/market/widgets/common_filter_mixin.dart';
import 'package:cs2go_app/pages/market/widgets/entrance_common_filter.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/pages/stocks/model/pocket.dart';
import 'package:cs2go_app/pages/stocks/model/steam_inventory_picker_model.dart';
import 'package:cs2go_app/pages/stocks/model/steam_inventory_wrapper.dart';
import 'package:cs2go_app/pages/stocks/widgets/count_value.dart';
import 'package:cs2go_app/pages/stocks/widgets/picker_bar.dart';
import 'package:cs2go_app/pages/stocks/widgets/safe_area_bar.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_inventory_filter_widget.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_stock.dart';
import 'package:cs2go_app/pages/stocks/widgets/stocks_builder.dart';
import 'package:cs2go_app/provider/market_filter_model.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/system_message_model.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/utils/todo_list/system_message_manager.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:cs2go_app/widgets/overlay/overlay.dart';
import 'package:cs2go_app/widgets/refresher.dart';
import 'package:cs2go_app/widgets/small_horn.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:provider/provider.dart';

typedef SteamInventoryPickerModelBuilder = SteamInventoryPickerModel Function();
typedef SteamInventoryPickerSelectionChanged = Function(
    List<SteamInventoryWrapper> items);

class SteamInventoryPicker extends StatefulWidget with AppbarBuilder {
  SteamInventoryPicker({
    Key? key,
    this.enableSmallHorn = true,
    this.enableSearch = true,
    this.enableSummary = true,
    this.enablePickSummary = true,
    this.padding = const EdgeInsets.only(
      left: Dimens.screenPadding,
      bottom: -1,
      right: Dimens.screenPadding,
    ),
    this.modelBuilder,
    this.selectionChanged,
  }) : super(key: key);

  /// 是否开启小喇叭显示。默认true
  final bool enableSmallHorn;

  /// 是否开启搜索功能。默认true
  final bool enableSearch;

  /// 是否允许概览（库存多少件，价值多少）。默认true
  final bool enableSummary;

  /// 是否允许选中概览（选了多少件）。默认true
  final bool enablePickSummary;

  /// 四周内容填充。默认EdgeInsets.only(left: Dimens.gap15,bottom: -1,right: Dimens.gap15,)
  /// bottom < 0时 会自动使用SafeArea.bottom
  final EdgeInsets padding;

  /// 自定义的model builder。
  final SteamInventoryPickerModelBuilder? modelBuilder;

  /// 选中回调
  final SteamInventoryPickerSelectionChanged? selectionChanged;

  @override
  _SteamInventoryPickerState createState() => _SteamInventoryPickerState();
}

class _SteamInventoryPickerState extends State<SteamInventoryPicker>
    with
        StocksBuilder,
        AutomaticKeepAliveClientMixin,
        CommonFilterMixin,
        UserObserverMixin,
        GameSelectStateMixin {
  // 负责筛选器数据
  late MarketFilterModel _filterModel;
  late final SteamInventoryPickerModel _model;

  /// 当[_model]属性有外部构造后，使用该属性保留外部的回调
  late final SteamInventoryPickerModelHooks? _modelHooks;
  late final TextEditingController _searchController = TextEditingController();

  /// 选中条目的口袋
  final Pocket<SteamInventoryWrapper> _pocket = Pocket();

  bool get _allItemPicked =>
      _model.list.where((element) => element.selectable).length ==
          _pocket.count &&
      _pocket.isNotEmpty;

  Future<CountValueData>? _summaryFuture;

  /// 饰品下架事件
  StreamSubscription<OfflineSellingEvent>? _offlineSubscription;

  StreamSubscription<HiddenOverlayEvent>? _hiddenOverlaySubscription;

  late final GlobalKey _summaryWidgetKey = GlobalKey();
  AppOverlay? _overlay;

  @override
  onUserLogin(LoginData user) {
    _searchController.text = '';
    _model.filterParameter.keyword = _searchController.text;
    _model.refresh();
    _pocket.removeAll();
    _summaryFuture = _model.fetchInventoryData();
    _notifyChanged();
    setState(() {});
  }

  _beforeRefresh() {
    _modelHooks?.beforeRefresh?.call();
  }

  _afterRefresh() {
    _modelHooks?.afterRefresh?.call();
    _pocket.removeAll();
    _afterDataChange();
  }

  _beforeLoadMore() {
    _modelHooks?.beforeLoadMore?.call();
  }

  _afterLoadMore() {
    _modelHooks?.afterLoadMore?.call();
    _afterDataChange();
  }

  _afterDataChange() {
    setState(() {});
  }

  // 初始化筛选项信息
  void _initFilterData() {
    _filterModel = MarketFilterModel(context);
    _filterModel.initData();
  }

  _onSearchKeywordChanged(String? keyword) {
    if (keyword == null) {
      return;
    }
    _searchController.text = keyword;
    _pocket.removeAll();
    _model.filterParameter.keyword = _searchController.text;
    _model.clearListData();
    _model.refresh();
    _notifyChanged();
  }

  _onRefresh() {
    _pocket.removeAll();
    _summaryFuture = _model.fetchInventoryData();
    setState(() {});
    _notifyChanged();
  }

  _notifyChanged() {
    if (widget.selectionChanged != null) {
      widget.selectionChanged!(List.from(_pocket.items));
    }
  }

  /// 默认排序，价格排序
  _onQuickFilterClick() {
    final currentValue = _model.filterParameter.orderBy ?? 0;
    // 参数值：默认_0、升序_1、降序_2
    // 切换顺序：默认->降序->升序->默认
    int newValue = 0;
    if (currentValue == 0) {
      newValue = 2;
    } else if (currentValue == 2) {
      newValue = 1;
    } else if (currentValue == 1) {
      newValue = 0;
    } else {
      newValue = 0;
    }
    if (newValue == currentValue) {
      return;
    }
    // 打点：点击固定筛选项
    EventTrackerInventory.clickInventoryFixedFilter();
    _model.filterParameter.orderBy = newValue;
    _model.clearListData();
    _model.refresh();
    _pocket.removeAll();
    setState(() {});
    _notifyChanged();
  }

  _checkIfNeedsDismissOverlay() {
    _overlay?.dismiss();
    _overlay = null;
  }

  @override
  reloadDataByGameSelected() {
    setState(() {
      _initFilterData();
      _model.filterParameter.orderBy = null;
      _model.filterParameter.keyword = "";
      _searchController.text = "";
      _pocket.removeAll();
      _model.clearListData();
      _summaryFuture = _model.fetchInventoryData();
    });
    _model.refresh();
  }

  @override
  initState() {
    super.initState();

    // 初始化筛选项信息
    _initFilterData();

    if (widget.modelBuilder != null) {
      _model = widget.modelBuilder!();

      /// 保留
      _modelHooks = SteamInventoryPickerModelHooks()
        ..beforeRefresh = _model.beforeRefresh
        ..afterRefresh = _model.afterRefresh
        ..beforeLoadMore = _model.beforeLoadMore
        ..afterLoadMore = _model.afterLoadMore;

      /// 重置
      _model
        ..beforeRefresh = _beforeRefresh
        ..afterRefresh = _afterRefresh
        ..beforeLoadMore = _beforeLoadMore
        ..afterLoadMore = _afterLoadMore;
    } else {
      _model = SteamInventoryPickerModel()
        ..afterRefresh = _afterDataChange
        ..afterLoadMore = _afterDataChange;
    }

    _summaryFuture = _model.fetchInventoryData();

    _offlineSubscription = eventBusUtil.on<OfflineSellingEvent>((event) {
      _model.refresh();
      _pocket.removeAll();
      _notifyChanged();
      setState(() {});
    });

    _hiddenOverlaySubscription = eventBusUtil.on<HiddenOverlayEvent>((e) {
      _checkIfNeedsDismissOverlay();
    });
  }

  @override
  dispose() {
    _offlineSubscription?.cancel();
    _hiddenOverlaySubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Selector<SystemMessageProvider, SmallHornDataModel?>(
        selector: (_, systemMessage) => systemMessage.smallHornStock,
        builder: (_, smallHornData, child) {
          return Container(
            color: Colors.white,
            child: AbsorbPointer(
              absorbing: _model.isBusy,
              child: Column(
                children: [
                  /// 搜索
                  if (widget.enableSearch)
                    Container(
                      padding: EdgeInsets.only(top: 5),
                      child: SearchWidget(
                        controller: _searchController,
                        onValueChangedCallBack: (value) {
                          _onSearchKeywordChanged(value);
                        },
                        onEditingClick: (value) {
                          _checkIfNeedsDismissOverlay();
                          NavigatorUtils.push<String>(context,
                                  SearchIndexPageRoute(getKeyWorkResult: true))
                              .then(_onSearchKeywordChanged);
                        },
                      ),
                    ),

                  /// 小喇叭
                  if (widget.enableSmallHorn && smallHornData != null)
                    SmallHorn(
                      text: smallHornData.title,
                      textColor: smallHornData.titleColor,
                      backGroundColor: smallHornData.backgroundColor,
                      padding: EdgeInsets.symmetric(
                          horizontal: Dimens.screenPadding),
                      onTap: () {
                        globalSystemMessageProvider.updateSmallHornStock(null);
                      },
                    ),

                  /// 库存总览
                  if (widget.enableSummary)
                    Column(
                      children: [
                        FutureBuilder<CountValueData>(
                          future: _summaryFuture,
                          builder: _buildStocksSummary,
                        ),
                        // 筛选结果
                        showFilterResult(filterModel: _filterModel)
                      ],
                    ),
                  Expanded(
                    child: Refresher<SteamInventoryWrapper,
                        SteamInventoryPickerModel>(
                      model: _model,
                      builder: (BuildContext context,
                          SteamInventoryPickerModel model) {
                        return AlignedGridView.count(
                          crossAxisCount: 2,
                          itemCount: model.list.length,
                          padding: EdgeInsets.only(
                            left: widget.padding.left,
                            right: widget.padding.right,
                            bottom: widget.padding.bottom >= 0
                                ? widget.padding.bottom
                                : MediaQuery.of(context).padding.bottom,
                          ),
                          crossAxisSpacing: Dimens.gap8,
                          mainAxisSpacing: Dimens.gap8,
                          itemBuilder: _buildItemWidget,
                        );
                      },
                      onRefresh: _onRefresh,
                    ),
                  ),

                  /// 选中概览
                  if (widget.enablePickSummary)
                    ProviderWidget<SteamInventoryPickerModel>(
                      model: _model,
                      onModelReady: (ChangeNotifier model) {},
                      builder: (BuildContext context,
                          SteamInventoryPickerModel value, Widget? child) {
                        return SafeAreaBar(children: [
                          _buildPickSummary(context),
                          const Divider(
                            height: 1,
                          ),
                        ]);
                      },
                    ),
                ],
              ),
            ),
          );
        });
  }

  Widget _buildStocksSummary(
      BuildContext context, AsyncSnapshot<CountValueData> snapshot) {
    return Container(
      key: _summaryWidgetKey,
      height: 39,
      padding: EdgeInsets.only(
        left: widget.padding.left,
        right: widget.padding.right,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (snapshot.hasError) ...[
            const Icon(
              Icons.refresh,
              size: 15,
            ),
            const SizedBox(
              width: Dimens.gap8,
            ),
          ],
          RichText(
            text: TextSpan(
              style: TextStyle(fontSize: 13, color: AppColors.color666),
              children: [
                TextSpan(text: '${S.of(context).pieceNumber} '),
                TextSpan(
                  text: "${snapshot.data?.count ?? '-'}",
                  style: buildHighlightTextStyle(),
                ),
                const TextSpan(text: '  '),
                TextSpan(text: '${S.of(context).estimatePrice} '),
                TextSpan(
                  text: (snapshot.data?.value
                          .toStringAsFixed(2)
                          .insertSymbolAtStart() ??
                      '-'),
                  style: buildHighlightTextStyle(),
                ),
              ],
            ),
          ),
          const Spacer(),
          // 价格排序
          InkWell(
            child: SteamInventoryFilterWidget(
              value: _model.filterParameter.orderBy,
            ),
            onTap: () {
              _onQuickFilterClick();
            },
          ),
          // 筛选器入口
          EntranceCommonFilter(
            onTap: () {
              showMarketFilterView(filterModel: _filterModel);
            },
            leftSize: 16,
          ),
        ],
      ),
    );
  }

  Widget? _buildItemWidget(BuildContext context, int index) {
    SteamInventoryWrapper item = _model.list[index];
    return SteamStockSelectable(
      data: item,
      usable: !item.selling && !item.locking && !item.unavailable,
      initValue: _pocket.include(item),
      selectResolver: (select) {
        if (item.locking) {
          toastInfo(S.current.goodsCDing);
          return false;
        }
        if (item.unavailable) {
          toastInfo(S.current.goodsUnavailable);
          return false;
        }
        if (item.selling) {
          toastInfo(S.current.goodsSelling);
          return false;
        }
        return !select;
      },
      onValueChange: (value) {
        setState(() {
          if (value) {
            _pocket.add(item);
          } else {
            _pocket.remove(item);
          }
          _notifyChanged();
        });
      },
    );
  }

  Widget _buildPickSummary(BuildContext context) {
    return PickerBar(
      picked: _pocket.count,
      total: _model.total,
      allPicked: _allItemPicked,
      onPickAll: () {
        if (_allItemPicked) {
          return;
        }
        // 打点：全选
        EventTrackerInventory.clickInventoryAllSelectBtn();
        setState(() {
          final canPicked = _model.list.where((element) => element.selectable);
          final pickAll = !_allItemPicked;
          if (pickAll) {
            _pocket.removeAll();
            _pocket.addAll(canPicked);
            _notifyChanged();
          }
        });
      },
      onCancel: () {
        // 打点点击取消
        EventTrackerInventory.clickInventoryCancelSelectBtn();
        if (_pocket.isEmpty) {
          return;
        }
        setState(() {
          _pocket.removeAll();
        });
        toastInfo(S.current.selectionCleaned);
        _notifyChanged();
      },
      onOnline: () {
        _onSellClick(context);
      },
    );
  }

  _onSellClick(BuildContext context, {bool loopCheck = false}) async {
    if (_pocket.isEmpty == true) {
      toastInfo(S.current.selectGoodsToSell);
      return;
    }
    if (!loopCheck) {
      // 上报点击上架
      EventTrackerInventory.clickInventoryPageArriveBtn(_model.total);
    }
    final checker = RequirementChecker.only(items: [
      /// 账号封禁
      RequirementItem.account,

      /// 绑定手机号
      RequirementItem.phoneBinding,

      /// 库存公开，api，交易链接
      RequirementItem.steamAllInfo,

      /// 店铺封禁
      RequirementItem.shop,

      /// 在架数量
      RequirementItem.shopSellingBuffer,

      /// 店铺在线
      RequirementItem.shopOffline,
    ]);
    context.showLoading();
    final anyChecker = await checker.check();
    context.hideLoading();
    if (anyChecker != null) {
      final ret = await anyChecker.process(context, BusinessTypeEnum.sell);

      /// 店铺离线，不再可以上架
      if (anyChecker is ShopOfflineChecker) {
        if (ret is DialogPopValueNavigate) {
          context.router
              .push(ShopSettingPageRoute(fromPage: PageNameEnum.myInventory));
        }
      }

      /// 绑定手机号流程完毕，可以继续上架
      else if (anyChecker is PhoneBindingChecker && ret == true) {
        // 继续检查，可能存在PhoneBindingChecker后面的校验不通过的情况
        _onSellClick(context, loopCheck: true);
      }
      return;
    }
    _navigateToConfirmPrice(context);
  }

  /// 跳转到饰品上架页面
  _navigateToConfirmPrice(BuildContext context) async {
    final route = ConfirmPricePageRoute(
        items: _pocket.items,
        onSuccess: () {
          eventBusUtil.emit(OnlineSellingEvent());
          _pocket.removeAll();
          _model.refresh();
          setState(() {});
          _notifyChanged();
        });
    context.router.push(route);
  }

  @override
  void reloadDataWithFilterChanged() {
    _filterModel.getLastedRequestParameters().then((filterParameters) {
      _model.clearListData();
      _model.setFilterParameterWithMap(filterParameterMap: filterParameters);
      _pocket.removeAll();
    });
  }

  @override
  bool get wantKeepAlive => true;

  @override
  PageNameEnum currentPageName() {
    return PageNameEnum.myInventory;
  }
}

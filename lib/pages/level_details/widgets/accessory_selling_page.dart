import 'dart:async';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/events/buy_success_event.dart';
import 'package:cs2go_app/events/market_not_exist_event.dart';
import 'package:cs2go_app/events/zero_buy_will_pop.dart';
import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/mixins/buy_transaction_observer_mixin.dart';
import 'package:cs2go_app/mixins/selling_price_observer_mixin.dart';
import 'package:cs2go_app/mixins/user_observer_mixin.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/level_details/model/selling_fixed_filter_model.dart';
import 'package:cs2go_app/pages/level_details/model/selling_item_model.dart';
import 'package:cs2go_app/pages/level_details/model/selling_list_data_model.dart';
import 'package:cs2go_app/pages/level_details/widgets/sell_fixed_filter_btn.dart';
import 'package:cs2go_app/pages/level_details/widgets/spu_page_selling_list_item.dart';
import 'package:cs2go_app/pages/login/model/login_data.dart';
import 'package:cs2go_app/pages/market/model/filter_request_parameters.dart';
import 'package:cs2go_app/pages/market/model/filter_selected_item_data.dart';
import 'package:cs2go_app/pages/market/widgets/common_filter_mixin.dart';
import 'package:cs2go_app/pages/order/mixin/buy_mixin.dart';
import 'package:cs2go_app/provider/global.p.dart';
import 'package:cs2go_app/provider/guide_function_tools.dart';
import 'package:cs2go_app/provider/market_filter_model.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/tool/event_tracker_context.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:showcaseview/showcaseview.dart';

/// 一个饰品的正在出售列表页
class AccessorySellingPage extends StatefulWidget {
  const AccessorySellingPage({
    Key? key,
    required this.marketHashName,
    required this.needFilter,
    this.activityCode,
    this.zeroBuyActivity,
  }) : super(key: key);

  // 物品分类HashName
  final String marketHashName;

  // 活动代码（可以适用于所有活动）
  final String? activityCode;

  // 应用内独享的零元购活动（需要配合活动代码使用）
  final bool? zeroBuyActivity;

  /// 需要通用筛选器
  final bool needFilter;

  @override
  _AccessorySellingPageState createState() => _AccessorySellingPageState();
}

class _AccessorySellingPageState extends State<AccessorySellingPage>
    with
        AutomaticKeepAliveClientMixin,
        CommonFilterMixin,
        BuyTransactionObserverMixin,
        SellingPriceObserverMixin,
        BuyMixin,
        UserObserverMixin {
  StreamSubscription<ZeroBuyWillPopEvent>? _zeroBuyWillPopSubscription;

  // 用于页面数据异步初始化
  late Future<void>? _calculation;

  /// 固定筛选项列表
  List<FilterSummary>? _filterList;

  /// 固定筛选器（排序）
  SellingFixedFilterModel? filterOrderByModel;

  /// 固定筛选器（磨损度）
  SellingFixedFilterModel? filterExteriorModel;

  /// 固定筛选器（渐变区间等）
  SellingFixedFilterModel? filterFadePhaseModel;

  /// 固定筛选器（款式）
  SellingFixedFilterModel? filterPhaseModel;

  // 展示点击第一个物品的引导
  bool get guideClickFirstItem =>
      guideOpenGoodsDetail || zeroBuyActivityEffective;

  // 引导打开详情
  bool guideOpenGoodsDetail = false;

  // 零元购活动有效
  bool get zeroBuyActivityEffective =>
      widget.zeroBuyActivity == true &&
      widget.activityCode != null &&
      widget.activityCode!.isNotEmpty;

  // 保存引导视图的context
  BuildContext? contextShowCaseWidget;

  // 负责筛选器数据
  late MarketFilterModel _filterModel;
  final SellListModel _model = SellListModel();
  final GlobalKey _keyZeroBuyGuide = GlobalKey();
  late final GlobalKey _filterWidgetKey = GlobalKey();
  bool shouldShowCaseView = true;

  @override
  onPayItemNotFound(MarketNotExistEvent event) {
    _model.refresh();
  }

  @override
  onPaySuccess(BuySuccessEvent event) {
    _model.refresh();
  }

  @override
  onSellingPriceChanged() {
    _model.refresh();
  }

  @override
  onUserLogin(LoginData user) {
    _model.refresh();
  }

  @override
  void initState() {
    super.initState();
    _model.marketHashName = widget.marketHashName;
    _model.activityCode = widget.activityCode;

    // 获取是否需要展示引导
    guideOpenGoodsDetail = defaultGlobalStore.guideFunctionTools
            ?.guideShouldShow(GuideFunctionTools.keySpuListClickOpenDetail) ??
        false;

    // 初始化固定筛选项信息
    _calculation = getFixedFilterData();

    // 初始化筛选项信息
    initFilterData();

    // 监听在售页面安卓返回按钮事件，将引导视图隐藏
    _zeroBuyWillPopSubscription = eventBusUtil.on<ZeroBuyWillPopEvent>((e) {
      try {
        if (contextShowCaseWidget != null) {
          ShowCaseWidget.of(contextShowCaseWidget!).completed(_keyZeroBuyGuide);
        }
      } catch (e) {}
    });
  }

  @override
  void dispose() {
    super.dispose();
    _zeroBuyWillPopSubscription?.cancel();
  }

  // 初始化筛选项信息
  void initFilterData() {
    _filterModel = MarketFilterModel(context,
        initialMarketHashName: widget.marketHashName);
    if (widget.needFilter) {
      _filterModel.initData();
    }
  }

  @override
  void didUpdateWidget(covariant AccessorySellingPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    // 监听父组件的数据变化，响应刷新
    if (_model.marketHashName != widget.marketHashName) {
      _model.marketHashName = widget.marketHashName;
      _model.activityCode = widget.activityCode;
      _model.resetRequestParameter();

      updateFixedFilter();
      getFixedFilterData().then((value) {
        _model.list.clear();
        _model.initData();

        // 初始化筛选项信息
        setState(() {
          initFilterData();
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return FutureBuilder(
      future: _calculation,
      builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
        if (snapshot.connectionState == ConnectionState.none ||
            snapshot.connectionState == ConnectionState.waiting) {
          return showPlaceholderLoading(
            context: context,
          );
        } else {
          if (snapshot.hasError || _filterList == null) {
            return showPlaceholderError(
                context: context,
                onTap: () {
                  setState(() {
                    _calculation = getFixedFilterData();
                  });
                });
          } else {
            return ShowCaseWidget(
              builder: Builder(
                  builder: (context) => Provider(
                        create: (BuildContext context) {
                          return EventTrackerContext(
                              page: PageNameEnum.spuDetail);
                        },
                        child: Consumer<EventTrackerContext>(
                          builder: (context, value, child) {
                            updateEventTrackerUsedContext(context);
                            return Column(
                              children: [
                                ProviderWidget<MarketFilterModel>(
                                  builder: _initFilterBar,
                                  model: _filterModel,
                                  onModelReady: (model) {},
                                  autoDispose: true,
                                  child: _initFilterBar(
                                      context, _filterModel, null),
                                ),
                                Expanded(
                                  child: ProviderWidget<SellListModel>(
                                    builder: buildBody,
                                    model: _model,
                                    onModelReady: (model) => model.initData(),
                                    autoDispose: true,
                                    child: buildBody(context, _model, null),
                                  ),
                                )
                              ],
                            );
                          },
                        ),
                      )),
            );
          }
        }
      },
    );
  }

  /// 列表主体
  Widget buildBody(BuildContext context, SellListModel _model, Widget? child) {
    return CustomRefreshListWidget(
      productRealWidget: () {
        return ListView.separated(
          itemCount: _model.list.length,
          separatorBuilder: (context, index) => const Divider(
            height: 0,
            thickness: 0.5,
            color: AppColors.dividingGrayLine,
            indent: Dimens.screenPadding,
            endIndent: Dimens.screenPadding,
          ),
          itemBuilder: (context, index) {
            // 崩溃统计标示此处可能存在越界问题
            if (index >= _model.list.length) {
              return Container();
            }
            SellingItemModel item = _model.list[index];
            if (guideClickFirstItem == true && index == 0) {
              // 布局完成，更新到选中位置
              if (shouldShowCaseView == true) {
                shouldShowCaseView = false;
                WidgetsBinding.instance.addPostFrameCallback((callback) {
                  contextShowCaseWidget = context;
                  ShowCaseWidget.of(context).startShowCase([_keyZeroBuyGuide]);
                });
              }
              if (guideOpenGoodsDetail) {
                defaultGlobalStore.guideFunctionTools
                    ?.saveKey(GuideFunctionTools.keySpuListClickOpenDetail);
                return buildShowCaseOpenDetailNode(
                    _keyZeroBuyGuide, context, item);
              } else if (zeroBuyActivityEffective) {
                return buildShowCaseZeroBuyNode(
                    _keyZeroBuyGuide, context, item);
              } else {
                return buildNode(context, item);
              }
            } else {
              return buildNode(context, item);
            }
          },
        );
      },
      itemCount: _model.list.length,
      stateModel: _model,
      controller: _model.refreshController,
      onRefresh: _model.refresh,
      onLoading: _model.loadMore,
      showNeedLoginFooter: _model.showNeedLoginFooter,
    );
  }

  // 单个在售物品（打开详情）
  Widget buildShowCaseOpenDetailNode(
      GlobalKey key, BuildContext context, SellingItemModel item) {
    // 屏幕宽度，减去组件内置的左侧间距16
    double guideWidgetWidth = MediaQuery.of(context).size.width;
    return Container(
      child: Showcase.withWidget(
        key: key,
        child: buildNode(context, item),
        container: Container(
          width: guideWidgetWidth,
          padding: EdgeInsets.only(right: 16 + 15),
          // height: 100,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Container(
                // margin: EdgeInsets.only(left: 16),
                width: 45,
                height: 45,
                child: Image(
                  image: Assets.images.market.guideArrowZeroBuy.toImageProvider,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                S.current.clickToViewDetails,
                // "Your sender's profile Your sender's profile Your sender's profile Your sender's profile",
                style: TextStyle(color: Colors.white, fontSize: 20),
              )
            ],
          ),
        ),
        height: 500,
        width: guideWidgetWidth,
      ),
    );
  }

  // 单个在售物品（0元购引导）
  Widget buildShowCaseZeroBuyNode(
      GlobalKey key, BuildContext context, SellingItemModel item) {
    // 屏幕宽度，减去组件内置的左侧间距16
    double guideWidgetWidth = MediaQuery.of(context).size.width - 16;
    return Container(
      child: Showcase.withWidget(
        key: key,
        child: buildNode(context, item),
        container: Container(
          width: guideWidgetWidth,
          padding: EdgeInsets.only(right: 16 + 15),
          // height: 100,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: <Widget>[
              Container(
                margin: EdgeInsets.only(left: 16),
                width: 45,
                height: 45,
                child: Image(
                  image: Assets.images.market.guideArrowZeroBuy.toImageProvider,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                S.current.clickToBuy,
                // "Your sender's profile Your sender's profile Your sender's profile Your sender's profile",
                style: TextStyle(color: Colors.white, fontSize: 20),
              )
            ],
          ),
        ),
        height: 500,
        width: guideWidgetWidth,
      ),
    );
  }

  // 单个在售物品
  Widget buildNode(BuildContext context, SellingItemModel item) {
    return SpuPageSellingListItem(
      context: context,
      model: item,
      btnBuyAction: (Market value) async {
        // 上报点击购买
        EventTrackerBuy.clickMallSellingBuyBtn(
            fromPage: PageNameEnum.skuDetail,
            hashName: value.marketHashName,
            weaponType: value.categoryType,
            hadLogin: defaultUserModel.hasUser);

        // 购买dqf物品
        if (value.type == 1) {
          await buyDQFMarket(
              fromPage: PageNameEnum.spuDetail,
              marketHashName: value.marketHashName!,
              asset: value.appAsset,
              price: value.sellPrice.toDouble(),
              currency: value.currencyLocal,
              activityCode: widget.activityCode);
        }
        // 购买普通上架物品
        else {
          await buyMarket(
            fromPage: PageNameEnum.spuDetail,
            asset: value.appAsset,
            price: value.sellPrice.toDouble(),
            currency: value.currencyLocal,
          );
        }
      },
    );
  }

  /// 初始化筛选器菜单
  Widget _initFilterBar(
      BuildContext context, MarketFilterModel model, Widget? child) {
    return Container(
      color: AppColors.colorFFF,
      child: Column(
        children: [
          // 固定筛选项
          Container(
            height: 30,
            width: double.infinity,
            color: Colors.transparent,
            child: Row(
              children: [
                Expanded(
                    child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      // 排序
                      if (filterOrderByModel != null)
                        SellFixedFilterBtn(
                          keyLocation: _filterWidgetKey,
                          model: filterOrderByModel!,
                          onChanged: (value) {
                            final orderByValue = value.value.toIntOr(0);
                            // 排序打点
                            EventTrackerSelling.clickMallSellingFixedFilter(
                                'sort', orderByValue);
                            _model.setFilterParameterWithOrderBy(orderByValue);
                          },
                        ),
                      // 磨损区间
                      if (filterExteriorModel != null)
                        SellFixedFilterBtn(
                          keyLocation: _filterWidgetKey,
                          model: filterExteriorModel!,
                          onChanged: (value) {
                            bool needClear = true;
                            if (value.defaultData == true &&
                                value.value == '-1') {
                              needClear = false;
                              showMarketFilterView(filterModel: _filterModel);
                            }

                            if (needClear) {
                              EventTrackerSelling.clickMallSellingFixedFilter(
                                  'exterior_value', value.value);
                              _filterModel.clearExteriorValue();
                              reloadByFilterChanged();
                            }
                          },
                        ),
                      // 渐变区间
                      if (filterFadePhaseModel != null)
                        SellFixedFilterBtn(
                          keyLocation: _filterWidgetKey,
                          model: filterFadePhaseModel!,
                          onChanged: (value) {
                            bool needClear = true;
                            if (value.defaultData == true &&
                                value.value == '-1') {
                              needClear = false;
                              showMarketFilterView(filterModel: _filterModel);
                            }

                            if (needClear) {
                              EventTrackerSelling.clickMallSellingFixedFilter(
                                  'fade_phase', value.value);
                              _filterModel.clearFadePhaseValue();
                              reloadByFilterChanged();
                            }
                          },
                        ),
                      // 款式
                      if (filterPhaseModel != null)
                        SellFixedFilterBtn(
                          keyLocation: _filterWidgetKey,
                          model: filterPhaseModel!,
                          onChanged: (value) {
                            EventTrackerSelling.clickMallSellingFixedFilter(
                                'phase', value.value);
                            _filterModel
                                .updatePhaseValueByFixedFilter(value.value);
                            reloadByFilterChanged();
                          },
                        ),
                    ],
                  ),
                )),

                /// 筛选器入口Icon
                if (widget.needFilter && model.emptyData == false)
                  CustomGestureDetector(
                    onTap: () {
                      showMarketFilterView(filterModel: _filterModel);
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        const SizedBox(
                          width: Dimens.screenPadding,
                        ),
                        IconFont(
                          IconNames.icon_screen,
                          size: 11,
                          color: '#8C9195',
                        ),
                        const SizedBox(
                          width: Dimens.screenPadding,
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),

          /// 辅助固定筛选器列表弹出定位使用
          Container(
            key: _filterWidgetKey,
            height: 0,
          ),
          // 筛选结果项
          showFilterResult(filterModel: _filterModel)
        ],
      ),
    );
  }

  // 筛选项更新触发列表刷新
  @override
  void reloadDataWithFilterChanged() {
    reloadByFilterChanged();
  }

  /// 统一处理跟筛选器相关的更新操作
  void reloadByFilterChanged() {
    _filterModel.getLastedRequestParameters().then((filterParameters) {
      for (var key in filterParameters.keys) {
        // 固定筛选项磨损值如果有效，重新赋值
        // 处理磨损区间数据
        if (key == keyFilterExterior) {
          dealWithFixedFilterData(filterExteriorModel, filterParameters, key);
        }
        // 处理渐变区间数据
        else if (key == keyFilterFadePhase) {
          dealWithFixedFilterData(filterFadePhaseModel, filterParameters, key);
        }
        // 处理款式数据
        else if (key == keyFilterPhase) {
          final list = filterPhaseModel?.list ?? [];
          var value = filterParameters[key] ?? '';

          list.forEach((element) {
            if (element.value == value) {
              filterPhaseModel?.selectedValue = element;
            }
          });
        }
      }
      _model.setFilterParameterWithMap(filterParameterMap: filterParameters);
    });
  }

  /// 从全局筛选器结果更新固定筛选器数据
  /// filterFixedModel 需要更新的固定筛选器数据
  /// data 全局筛选器对应的数据
  void dealWithFixedFilterData(SellingFixedFilterModel? filterFixedModel,
      Map<String, dynamic> data, String key) {
    if (filterFixedModel == null) {
      return;
    }
    var value = data[key];
    // 有手动输入的值，选中固定筛选的自定义
    if (value != null) {
      filterFixedModel.list.forEach((element) {
        if (element.value == '-1') {
          // 选中自定义
          filterFixedModel.selectedValue = element;
        }
      });
    } else {
      final selectedFixedExteriorFilter = filterFixedModel.selectedValue;

      if (selectedFixedExteriorFilter != null) {
        // 选中的默认值
        if (selectedFixedExteriorFilter.defaultData != true) {
          final exteriorValue = FilterSelectedItemData();
          exteriorValue.minValue = filterFixedModel.selectedValue?.minValue;
          exteriorValue.maxValue = filterFixedModel.selectedValue?.maxValue;
          data[key] = exteriorValue;
        } else {
          filterFixedModel.list.forEach((element) {
            if (element.value == '') {
              // 选中全部
              filterFixedModel.selectedValue = element;
            }
          });
        }
      }
    }
  }

  /// 加载固定筛选项数据
  Future<void> getFixedFilterData() async {
    final filterApi = BaseNetWork.instance.openapi.getFilterApi();
    // 筛选项
    final requestFilter =
        filterApi.marketDetailLess(marketHashName: widget.marketHashName);
    try {
      final response = await requestFilter;
      // 解析筛选项配置
      if (response.data!.code == 0) {
        final data = response.data!.data!.toList();
        _filterList = data;
        updateFixedFilter();
      }
    } catch (e) {
      Log.d(e);
    }
  }

  /// 解析特殊的固定筛选器数据（包装了两层）
  /// originalList 原始数据
  /// list 转换后的数据
  analysisSpecialFixedData(
      List<FilterItem>? originalList, List<SellingFixedFilterItemModel> list) {
    if (originalList != null && originalList.isNotEmpty) {
      final subItem = originalList.first;
      list.addAll((subItem.sub?.toList() ?? []).map((p0) =>
          SellingFixedFilterItemModel(
              name: p0.name ?? '', value: p0.value ?? '')));
    }
  }

  /// 同步新旧固定筛选项的选中内容
  /// currentModel 当前Model
  /// newModel 新生成的Model
  dealWithFixedModel(
      SellingFixedFilterModel? currentModel, SellingFixedFilterModel newModel) {
    final selectedValue = currentModel?.selectedValue;

    SellingFixedFilterItemModel? newSelectedValue = newModel.list.first;
    if (selectedValue != null) {
      newModel.list.forEach((element) {
        if (element.value == selectedValue.value) {
          newSelectedValue = element;
        }
      });
    }
    newModel.selectedValue = newSelectedValue;
  }

  /// 配置特殊的固定筛选项（会添加全部等内容）
  bool dealWithFixedFilterSectionValue(SellingFixedFilterModel tmpFilterModel,
      List<SellingFixedFilterItemModel> list) {
    if (list.isEmpty) {
      return false;
    }

    // 读取区间值
    tmpFilterModel.dealWithSectionValue();

    // 添加一个全部磨损在第一个
    list.insert(
        0,
        SellingFixedFilterItemModel(
            name: S.current.all,
            value: '',
            selectBtnShowName: tmpFilterModel.name,
            defaultData: true));
    // 添加一个自定义磨损在最后一个
    list.add(SellingFixedFilterItemModel(
        name: S.current.custom,
        value: '-1',
        selectBtnShowName: S.current.custom,
        defaultData: true));

    tmpFilterModel.selectedValue = tmpFilterModel.list.first;
    return true;
  }

  /// 配置特殊的固定筛选项（在开头添加一个全部）
  bool dealWithAddAllValueAtFirst(SellingFixedFilterModel tmpFilterModel,
      List<SellingFixedFilterItemModel> list) {
    if (list.isEmpty) {
      return false;
    }

    // 添加一个全部磨损在第一个
    list.insert(
        0,
        SellingFixedFilterItemModel(
            name: S.current.all,
            value: '',
            selectBtnShowName: tmpFilterModel.name,
            defaultData: true));

    tmpFilterModel.selectedValue = tmpFilterModel.list.first;
    return true;
  }

  /// 更新固定筛选项配置
  void updateFixedFilter() {
    SellingFixedFilterModel? tmpFilterModel;
    if (_filterList != null) {
      for (int i = 0; i < _filterList!.length; i++) {
        final element = _filterList![i];
        final List<SellingFixedFilterItemModel> list = [];
        final subList = element.list;

        tmpFilterModel = SellingFixedFilterModel(
            element.name ?? '', element.key ?? '', list);

        // 排序（需要同步老的选中状态）
        if (element.key == keyFilterOrderBy) {
          if (subList != null) {
            list.addAll(subList.map((p0) {
              final model = SellingFixedFilterItemModel(
                  name: p0.name ?? '', value: p0.value ?? '');
              if (p0.key == 'default') {
                // 默认排序不高亮显示
                model.defaultData = true;
              }
              return model;
            }));
          }
          if (list.isEmpty) {
            filterOrderByModel = null;
            continue;
          }
          dealWithFixedModel(filterOrderByModel, tmpFilterModel);
          filterOrderByModel = tmpFilterModel;
        }
        // 磨损度(不需要同步老的选中状态)
        else if (element.key == keyFilterExterior) {
          analysisSpecialFixedData(subList?.toList(), list);
          final result = dealWithFixedFilterSectionValue(tmpFilterModel, list);
          if (result == true) {
            filterExteriorModel = tmpFilterModel;
          } else {
            filterExteriorModel = null;
          }
        }
        // 渐变区间等(不需要同步老的选中状态)
        else if (element.key == keyFilterFadePhase) {
          analysisSpecialFixedData(subList?.toList(), list);
          final result = dealWithFixedFilterSectionValue(tmpFilterModel, list);
          if (result == true) {
            filterFadePhaseModel = tmpFilterModel;
          } else {
            filterFadePhaseModel = null;
          }
        }
        // 款式(不需要同步老的选中状态)
        else if (element.key == keyFilterPhase) {
          analysisSpecialFixedData(subList?.toList(), list);
          final result = dealWithAddAllValueAtFirst(tmpFilterModel, list);
          if (result == true) {
            filterPhaseModel = tmpFilterModel;
          } else {
            filterPhaseModel = null;
          }
        } else {
          continue;
        }
      }
    }
  }

  @override
  PageNameEnum currentPageName() {
    return PageNameEnum.spuDetail;
  }

  @override
  bool get wantKeepAlive => true;
}

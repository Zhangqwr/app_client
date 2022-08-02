import 'dart:async';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/accessory_image_ratio.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/constants/gaps.dart';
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
import 'package:cs2go_app/models/model_extension/extension_market.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/level_details/accessory_detail_page.dart';
import 'package:cs2go_app/pages/level_details/model/selling_item_model.dart';
import 'package:cs2go_app/pages/level_details/widgets/sell_price_filter.dart';
import 'package:cs2go_app/pages/login/model/login_data.dart';
import 'package:cs2go_app/pages/market/model/filter_request_parameters.dart';
import 'package:cs2go_app/pages/market/widgets/common_filter_mixin.dart';
import 'package:cs2go_app/pages/order/mixin/buy_mixin.dart';
import 'package:cs2go_app/pages/stocks/model/selling_inventory.dart';
import 'package:cs2go_app/provider/market_filter_model.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/tool/event_tracker_context.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion_sticker.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_cover.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:cs2go_app/widgets/getPriceShow.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:showcaseview/showcaseview.dart';

class SellListModel extends ViewStateRefreshListModel<SellingItemModel> {
  String? marketHashName;

  // 活动代码（可以适用于所有活动）
  String? activityCode;

  @override
  bool get loadMoreNeedLogin => true;

  /// 过滤参数Model
  final FilterRequestParameter _filterParameter = FilterRequestParameter();

  FilterRequestParameter get filterParameter => _filterParameter;

  // 属于通用筛选器请求时需要上报搜索结果
  bool? needReportBelongToCommonFilter;

  // 设置排序参数，然后进行刷新
  void setFilterParameterWithOrderBy(int orderBy) {
    _filterParameter.orderBy = orderBy;
    reloadData();
  }

  /// 设置过滤参数，重新请求数据（用于选择筛选项）
  /// unRefresh 需要刷新_不传值、不需要刷新_传true
  void setFilterParameterWithMap(
      {Map<String, dynamic>? filterParameterMap, bool? unRefresh}) {
    if (filterParameterMap == null) {
      return;
    }
    _filterParameter.applyFilterParameter(filterParameterMap);
    if (unRefresh == true) {
      // 设置参数：不刷新
      return;
    }

    needReportBelongToCommonFilter = true;

    reloadData();
  }

  void reloadData() {
    list.clear();
    refresh();
    notifyListeners();
  }

  @override
  int get pageSize => 10;

  @override
  Future<List<SellingItemModel>> loadData({int pageNum = 1}) async {
    List<SellingItemModel> ret = [];
    final api = BaseNetWork.instance.openapi.getMarketApi();
    final resp = await api.filterMarketV2(
        marketHashName: marketHashName,
        activityCode: activityCode,
        page: pageNum,
        size: pageSize,
        orderBy: _filterParameter.orderBy,
        keyword: _filterParameter.keyword,
        minPrice: _filterParameter.minPrice,
        maxPrice: _filterParameter.maxPrice,
        minExteriorValue: _filterParameter.minExterior,
        maxExteriorValue: _filterParameter.maxExterior,
        paintSeed: _filterParameter.paintSeed,
        isSticker: _filterParameter.stickers,
        isPatch: _filterParameter.clothChapter,
        isNameable: _filterParameter.rename,
        type: _filterParameter.type,
        rarity: _filterParameter.rarity,
        exterior: _filterParameter.exterior,
        quality: _filterParameter.quality,
        itemset: _filterParameter.itemSet,
        phase: _filterParameter.phase);
    if (resp.data!.code == 0) {
      final realResult =
          resp.data!.items.map((element) => SellingItemModel(element));
      ret.addAll(realResult);
      // 加载第一页时，上报是否加载到在售列表页数据
      if (pageNum == 1) {
        EventTrackerSelling.mallSellingLoadData(
            marketHashName, realResult.isNotEmpty);
      }
    }
    if (needReportBelongToCommonFilter == true) {
      // 筛选器参数更新，打点需要同步更新
      EventTrackerCommonFilter.clickFilterPanelConfirm(
          fromPage: PageNameEnum.spuDetail,
          hasData: ret.isNotEmpty,
          filterParamsModel: _filterParameter);
    }
    needReportBelongToCommonFilter = false;
    return ret;
  }
}

/// 一个饰品的正在出售列表页
class AccessorySellingPage extends StatefulWidget {
  const AccessorySellingPage(
      {Key? key,
      required this.marketHashName,
      required this.needFilter,
      this.activityCode,
      this.zeroBuyActivity})
      : super(key: key);

  final String marketHashName;

  // 活动代码（可以适用于所有活动）
  final String? activityCode;

  // 应用内独享的零元购活动（需要配合活动代码使用）
  final bool? zeroBuyActivity;

  /// 需要筛选器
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
  final GlobalKey _one = GlobalKey();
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

    // 初始化筛选项信息
    initFilterData();

    // 监听在售页面安卓返回按钮事件，将引导视图隐藏
    _zeroBuyWillPopSubscription = eventBusUtil.on<ZeroBuyWillPopEvent>((e) {
      try {
        if (contextShowCaseWidget != null) {
          ShowCaseWidget.of(contextShowCaseWidget!).completed(_one);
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
      _model.list.clear();
      _model.initData();

      // 初始化筛选项信息
      initFilterData();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ShowCaseWidget(
      builder: Builder(
          builder: (context) => Provider(
                create: (BuildContext context) {
                  return EventTrackerContext(page: PageNameEnum.spuDetail);
                },
                child: Consumer<EventTrackerContext>(
                  builder: (context, value, child) {
                    updateEventTrackerUsedContext(context);
                    return Column(
                      children: [
                        // Row(
                        //   children: [
                        //     SellPriceFilter(
                        //       onChanged: (value) {
                        //         _model.sort = value ?? 0;
                        //         _model.refreshController.requestRefresh();
                        //       },
                        //     ),
                        //   ],
                        // ),
                        // _initFilterBar(),
                        ProviderWidget<MarketFilterModel>(
                          builder: _initFilterBar,
                          model: _filterModel,
                          onModelReady: (model) {},
                          autoDispose: true,
                          child: _initFilterBar(context, _filterModel, null),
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
            SellingItemModel item = _model.list[index];
            if (zeroBuyActivityEffective == true && index == 0) {
              // 布局完成，更新到选中位置
              if (shouldShowCaseView == true) {
                shouldShowCaseView = false;
                WidgetsBinding.instance.addPostFrameCallback((callback) {
                  contextShowCaseWidget = context;
                  ShowCaseWidget.of(context).startShowCase([_one]);
                });
              }
              return buildShowCaseNode(_one, context, item);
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

  // 单个在售物品（0元购引导）
  Widget buildShowCaseNode(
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
    return InkWell(
      onTap: () {
        turnToSecondaryDetails(
            context: context,
            isNotUserGoods: item.base.isNotUserGoods,
            appAsset: item.base.appAsset,
            steamAppAsset: null,
            fromMarket: true);
      },
      child: Container(
        color: AppColors.colorFFF,
        padding: const EdgeInsets.symmetric(
            vertical: 13, horizontal: Dimens.screenPadding),
        child: Column(
          children: [
            Row(
              children: <Widget>[
                // 物品图
                SizedBox(
                  width: AccessoryImageDimens.w152.customFit,
                  child: AccessoryCover(
                      data: item,
                      enabledMarkers: [AccessoryCoverMarker.nameFlag],
                      borderRadius:
                          BorderRadius.all(Radius.circular(4.customFit))),
                ),
                Gaps.hGap8,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 价格
                      Row(
                        children: [
                          GetPriceShowWidget(
                            price: item.base.sellPrice,
                            priceSize: 28,
                            currency: item.base.currencyLocal,
                            currencySize: 24,
                            fontWeight: fontWeightMedium,
                            fontFamily: 'DDINExpPrice'
                          ),
                          Gaps.hGap5,
                          // 打折前价格大于0并且比折后价格高时才显示
                          if (item.base.originalPrice > 0 &&
                              item.base.originalPrice > item.base.sellPrice)
                            Expanded(
                              child: Text(
                                '${item.base.currencyLocal.toCurrencySymbol()}${item.base.originalPrice}',
                                textAlign: TextAlign.left,
                                softWrap: false,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    decoration: TextDecoration.lineThrough,
                                    fontSize: 22.customFit,
                                    fontFamily: 'DINCPrice',
                                    color: AppColors.color999),
                              ),
                            ),
                        ],
                      ),
                      Gaps.vGap7,
                      // 商家信息
                      Row(
                        children: [
                          SizedBox(
                            width: 28.customFit,
                            height: 28.customFit,
                            child: ClipOval(
                              child: NetImage(
                                fit: BoxFit.cover,
                                placeholder: Assets
                                    .images.my.defaultAvatar.toImageProvider,
                                url: item.base.userAvatar,
                              ),
                            ),
                          ),
                          Gaps.hGap5,
                          Expanded(
                            child: Text(
                              item.base.userName.toString(),
                              softWrap: false,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 24.customFit,
                                color: AppColors.color666,
                              ),
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ),
                itemOperationButton(
                  context,
                  item.base.accountId,
                  item.base,
                ),
              ],
            ),
            // 磨损印花信息
            AccessoryAbrasionSticker(
              exteriorValue: item.base.exteriorValue,
              stickerJson: item.base.stickerJson.toList(),
            ),
          ],
        ),
      ),
    );
  }

  /// 初始化筛选器菜单
  Widget _initFilterBar(
      BuildContext context, MarketFilterModel model, Widget? child) {
    return Stack(alignment: Alignment.center, children: <Widget>[
      Container(
        color: AppColors.colorFFF,
        child: Column(
          children: [
            // 排序筛选项
            Padding(
              padding: const EdgeInsets.only(top: 5.0),
              child: Container(
                height: 25,
                width: double.infinity,
                color: Colors.transparent,
                child: Stack(
                  children: [
                    // 固定筛选项（排序）
                    SizedBox(
                      height: 45,
                      child: Row(
                        children: [
                          SellPriceFilter(
                            onChanged: (value) {
                              EventTrackerSelling.clickMallSellingFixedFilter(
                                  value);
                              _model.setFilterParameterWithOrderBy(value ?? 0);
                            },
                          )
                        ],
                      ),
                    ),
                    if (widget.needFilter && model.emptyData == false)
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
                                size: 11,
                                color: '#8C9195',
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
            ),
            // 筛选结果项
            showFilterResult(filterModel: _filterModel)
          ],
        ),
      )
    ]);
  }

  // 筛选项更新触发列表刷新
  @override
  void reloadDataWithFilterChanged() {
    _filterModel.getLastedRequestParameters().then((filterParameters) {
      _model.setFilterParameterWithMap(filterParameterMap: filterParameters);
    });
  }

  // List<Widget> getPrintingList(List<SteamInventorySticker> printingData) {
  //   return printingData.map((item) => getItemContainer(item)).toList();
  // }
  //
  // Widget getItemContainer(SteamInventorySticker item) {
  //   return Padding(
  //     padding: const EdgeInsets.only(left: 6),
  //     child: Column(
  //       children: [
  //         Image.asset(
  //           item.img.toString(),
  //           height: 18,
  //         ),
  //         const Text(
  //           '100%',
  //           style: TextStyle(
  //             color: Color(0xFF666666),
  //             fontSize: 10,
  //           ),
  //         )
  //       ],
  //     ),
  //   );
  // }

  /// 物品状态
  Widget itemOperationButton(
      BuildContext buildContext, int? accountId, Market item) {
    var isMe = context.read<UserModel>().isMe(accountId);

    if (!isMe) {
      // 按钮_购买
      return BtnCustomWidget(
        minWidth: 74,
        minHeight: 30,
        title: S.current.commonBtnTitleBuy,
        titleSize: 22.customFit,
        titleColor: AppColors.colorFFF,
        onPressed: () async {
          EventTrackerSelling.clickMallSellingBuyBtn(
              item.marketHashName, item.categoryType, defaultUserModel.hasUser);

          // 购买dqf物品
          if (item.type == 1) {
            await buyDQFMarket(
                marketHashName: item.marketHashName!,
                asset: item.appAsset,
                price: item.sellPrice.toDouble(),
                currency: item.currencyLocal,
                activityCode: widget.activityCode);
            return;
          }

          // 购买普通上架物品
          await buyMarket(
            asset: item.appAsset,
            price: item.sellPrice.toDouble(),
            currency: item.currencyLocal,
          );
          _model.refresh();
        },
      );
    } else {
      // 按钮_改价
      return BtnCustomWidget(
        minWidth: 74,
        minHeight: 30,
        title: S.current.commonBtnTitleChangePrice,
        backgroundColor: Colors.transparent,
        borderColor: AppColors.primaryYellow,
        titleColor: AppColors.primaryYellow,
        onPressed: () async {
          /// TODO: 条件校验
          final route = ModifyPricePageRoute(
            items: [SellingInventory(item)],
          );
          NavigatorUtils.push(context, route);
        },
      );
    }
  }

  @override
  PageNameEnum currentPageName() {
    return PageNameEnum.spuDetail;
  }

  @override
  bool get wantKeepAlive => true;
}

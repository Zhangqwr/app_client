import 'dart:async';
import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/accessory_image_ratio.dart';
import 'package:cs2go_app/constants/business_type.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/events/buy_success_event.dart';
import 'package:cs2go_app/events/market_not_exist_event.dart';
import 'package:cs2go_app/events/want_terminal_event.dart';
import 'package:cs2go_app/events/zero_buy_will_pop.dart';
import 'package:cs2go_app/extensions/build_context.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/mixins/buy_transaction_observer_mixin.dart';
import 'package:cs2go_app/mixins/supply_transaction_observer_mixin.dart';
import 'package:cs2go_app/mixins/user_observer_mixin.dart';
import 'package:cs2go_app/models/follow_class_ids_model.dart';
import 'package:cs2go_app/models/model_extension/extension_steam_item.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/level_details/widgets/accessory_selling_page.dart';
import 'package:cs2go_app/pages/level_details/widgets/item_appearance.dart';
import 'package:cs2go_app/pages/level_details/widgets/moreOptions.dart';
import 'package:cs2go_app/pages/level_details/widgets/price_trend.dart';
import 'package:cs2go_app/pages/level_details/widgets/transaction_history.dart';
import 'package:cs2go_app/pages/level_details/widgets/want_to_buy.dart';
import 'package:cs2go_app/pages/login/model/login_data.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/ornaments_display.dart';
import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/share_link_builder.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/tool/event_tracker_router_observer.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_simple_cover.dart';
import 'package:cs2go_app/widgets/activity/zero_buy.dart';
import 'package:cs2go_app/widgets/convenient_button.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/custom_tab_bar/custom_tab_bar.dart';
import 'package:cs2go_app/widgets/custom_tab_bar/custom_tab_controller.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:cs2go_app/widgets/getPriceShow.dart';
import 'package:cs2go_app/widgets/share/share_button.dart';
import 'package:cs2go_app/widgets/share/share_content.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:cs2go_app/widgets/yellow_button.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

// 出售
String AccessoryCategoryDetailPageMenuKeySell = "tab-sell";
// 求购
String AccessoryCategoryDetailPageMenuKeyWant = "tab-want";
// 历史走势
String AccessoryCategoryDetailPageMenuKeyHistoricalTrend =
    "tab-historical-trend";
// 历史成交
String AccessoryCategoryDetailPageMenuKeyDealHistory = "tab-history";

/// 饰品分类详情 - 推荐/商城 点击item后进入
class AccessoryCategoryDetailPage extends StatefulWidget {
  // 品类唯一名称
  final String? marketHashName;

  // 活动代码（可以适用于所有活动）
  final String? activityCode;

  // 应用内独享的零元购活动（需要配合活动代码使用）
  final bool? zeroBuyActivity;

  // 默认选中的菜单Tab
  final String? defaultShowMenu;

  const AccessoryCategoryDetailPage({
    Key? key,
    @QueryParam("name") required this.marketHashName,
    @QueryParam("activity_code") this.activityCode,
    this.zeroBuyActivity,
    @QueryParam("default_show_menu") this.defaultShowMenu,
  }) : super(key: key);

  @override
  _AccessoryCategoryDetailPageState createState() =>
      _AccessoryCategoryDetailPageState();
}

class _AccessoryCategoryDetailPageState
    extends State<AccessoryCategoryDetailPage>
    with
        SingleTickerProviderStateMixin,
        BuyTransactionObserverMixin,
        SupplyTransactionObserverMixin,
        UserObserverMixin {
  // 是否允许返回(0元购需要提示之后才可以返回)
  bool allowPop = true;

  // 活动代码（可以适用于所有活动）
  String? _activityCode;

  // 应用内独享的零元购活动（需要配合活动代码使用）
  bool? _zeroBuyActivity;

  // 判断当前页面的0元购活动是否有效
  bool get zeroBuyActivityEffective => (_zeroBuyActivity == true &&
      _activityCode != null &&
      _activityCode!.isNotEmpty);

  // 用于页面数据异步初始化
  late Future<void>? _calculation;

  /// 外观列表
  List<LowPriceOut>? appearanceList;

  // 出售列表的Key（用于控制列表是否重建）
  GlobalKey _sellingListKey = GlobalKey();

  /// key用于打点上报(selectWant跟第二个标签求购绑定，切换顺序时，需要处理对应逻辑)
  final _tabContentList = [
    {
      'key': AccessoryCategoryDetailPageMenuKeySell,
      'name': S.current.commonBtnTitleSell
    },
    {
      'key': AccessoryCategoryDetailPageMenuKeyWant,
      'name': S.current.commonBtnTitleWant
    },
    {
      'key': AccessoryCategoryDetailPageMenuKeyHistoricalTrend,
      'name': S.current.commonBtnTitleHistoricalTrend
    },
    {
      'key': AccessoryCategoryDetailPageMenuKeyDealHistory,
      'name': S.current.commonBtnTitleDealHistory
    },
  ];

  // 磨损度数据
  List<LowPriceOut> abrasion = [];

  SteamItem? detailItem;

  /// 当前页面物品对应的HashName
  late String _marketHashName;

  late CustomTabController _tabController;

  // 子类高亮索引
  int childIndex = 0;

  StreamSubscription<WantTerminalEvent>? _terminalWantToBySubscription;

  @override
  onPayItemNotFound(MarketNotExistEvent event) {
    resetData(true);
  }

  @override
  onPaySuccess(BuySuccessEvent event) {
    // 0元购活动，购买成功之后，清理当前页面信息
    if (zeroBuyActivityEffective && _activityCode == event.activityCode) {
      _activityCode = null;
      _zeroBuyActivity = null;
      allowPop = true;
      _sellingListKey = GlobalKey();
    }
    resetData(true);
  }

  @override
  onSupplyItemNotFound() {
    resetData(true);
  }

  @override
  onSupplySuccess() {
    resetData(true);
  }

  @override
  onUserLogin(LoginData user) {
    resetData(true);
  }

  @override
  void initState() {
    super.initState();
    _terminalWantToBySubscription = eventBusUtil.on<WantTerminalEvent>((event) {
      resetData(true);
    });
    _marketHashName = widget.marketHashName ?? '';

    // 0元购逻辑
    _activityCode = widget.activityCode;
    _zeroBuyActivity = widget.zeroBuyActivity;

    // 0元购活动有效
    if (zeroBuyActivityEffective) {
      allowPop = false;
    }

    resetData(false);
    initTabController();
  }

  @override
  void dispose() {
    _terminalWantToBySubscription?.cancel();
    _tabController.dispose();
    super.dispose();
  }

  void initTabController() {
    // 处理默认选中的逻辑
    int initialIndex = 0;
    if (widget.defaultShowMenu != null) {
      for (int i = 0; i < _tabContentList.length; i++) {
        final value = _tabContentList[i];
        if (value['key'] == widget.defaultShowMenu) {
          initialIndex = i;
          break;
        }
      }
    }
    _tabController = CustomTabController(
        initialIndex: initialIndex,
        vsync: this,
        length: _tabContentList.length);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        final currentMenu = _tabContentList[_tabController.index];
        EventTrackerSelling.clickMallSellingTabChange(
            currentMenu['key'] as String);
      }
    });
  }

  void resetData(bool needSetState) {
    _calculation = _initPageData();
    _traceByFuture();
    if (needSetState) {
      setState(() {});
    }
  }

  /// 事件跟踪
  _traceByFuture() {
    _calculation?.then((value) {
      if (detailItem != null) {
        EventTrackerSelling.showMallSellingDetail(
            detailItem?.marketHashName, detailItem?.categoryType);
      }
    });
  }

  // 收藏 、 使用帮助
  Widget _builderWithValue(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (detailItem != null)
          Consumer<FollowClassIdsModel>(
            builder: (BuildContext context, value, Widget? child) {
              bool hadFollow =
                  value.isFollowed(marketHashName: detailItem!.marketHashName);
              return SizedBox(
                height: 44,
                child: ConvenientButton(
                  direction: Axis.horizontal,
                  children: [
                    const SizedBox(
                      width: 9.5,
                    ),
                    IconFont(
                      hadFollow
                          ? IconNames.icon_collection_1
                          : IconNames.icon_collection,
                      size: 18,
                      color: hadFollow ? '' : '#FFFFFF',
                    ),
                    const SizedBox(
                      width: 9.5,
                    ),
                  ],
                  onTap: () {
                    if (!UserModel.isLogin()) {
                      NavigatorUtils.push(
                        context,
                        LoginRoute(),
                      );
                      return;
                    }
                    _changeCollectState(!hadFollow);
                  },
                ),
              );
            },
          ),
        ShareButton(
          provider: () {
            return ShareContent(
                title: detailItem?.localMarket,
                url: ShareLinkBuilder.buildMarketCategoryLink(
                  detailItem?.marketHashName ?? "",
                ),
                current: getCurrentRoutePath(context.router));
          },
        ),
        MoreOptions(marketHashName: _marketHashName),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _calculation,
      builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
        Widget? body;
        if (snapshot.connectionState == ConnectionState.none ||
            snapshot.connectionState == ConnectionState.waiting) {
          if (detailItem != null) {
            body = _buildContentDetail(context);
          } else {
            body = _buildPlaceholderWidget(
                context,
                showPlaceholderLoading(
                  context: context,
                ));
          }
        } else {
          if (snapshot.hasError || detailItem == null) {
            body = _buildPlaceholderWidget(
                context,
                showPlaceholderError(
                    context: context,
                    onTap: () {
                      resetData(true);
                    }));
          } else {
            body = _buildContentDetail(context);
          }
        }
        return WillPopScope(
          onWillPop: () {
            if (!allowPop) {
              // 通知在售列表关闭引导视图
              eventBusUtil.emit(ZeroBuyWillPopEvent());
              // 给出放弃0元购活动的提示
              AppDialog<DialogPopValue?>(
                title: S.current.tips,
                contentWidgets: [
                  Center(
                    child: Text(
                      S.current.tipsZeroBuyActivityGiveUp,
                      textAlign: TextAlign.center,
                    ),
                  )
                ],
                actions: [
                  AppDialogAction.cancel(
                    title: S.current.commonBtnTitleCancel,
                    onTap: () {
                      AppDialog.dismiss(context, DialogPopValueCancel());
                    },
                  ),
                  AppDialogAction.confirm(
                    title: S.current.giveUp,
                    onTap: () {
                      AppDialog.dismiss(context, DialogPopValueOk());
                      allowPop = true;
                      // 执行放弃操作
                      ZeroBuy.waiveBuyExperience();
                      context.router.pop();
                    },
                  ),
                ],
              ).present(context).then((value) {});
            }
            // true 当前路由出栈退出
            return Future.value(allowPop);
          },
          child: Scaffold(
            backgroundColor: AppColors.fromHex('#F6F7FA'),
            body: body,
          ),
        );
      },
    );
  }

  Widget _buildBodyWidget(
      {required BuildContext context,
      required List<Widget> children,
      bool? effectiveData}) {
    return Consumer<UserModel>(
      builder: (context, value, child) {
        _tabController.enableSwitch = UserModel.isLogin();
        return Stack(
          alignment: Alignment.topLeft,
          children: [
            SizedBox(
              width: 750.w,
              child: Assets.images.levelDetailBg.image(fit: BoxFit.cover),
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppBar(
                  systemOverlayStyle: SystemUiOverlayStyle.light,
                  leading: const CustomBackButton(
                    lightColor: true,
                  ),
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  title: IconFont(
                    IconNames.icon_logo,
                    size: 20,
                  ),
                  centerTitle: true,
                  actions: [
                    if (effectiveData == true) _builderWithValue(context),
                  ],
                ),
                ...children,
              ],
            )
          ],
        );
      },
    );
  }

  /// 构建占位的内容（Loading、错误视图）
  Widget _buildPlaceholderWidget(BuildContext context, Widget placeholder) {
    return _buildBodyWidget(context: context, children: [
      Expanded(
        child: placeholder,
      )
    ]);
  }

  /// 构建真实的主体内容
  Widget _buildContentDetail(BuildContext context) {
    return _buildBodyWidget(context: context, effectiveData: true, children: [
      Container(
        margin: const EdgeInsets.only(left: 14, right: 14, bottom: 10, top: 5),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(4)),
        ),
        child: Column(children: [
          // 详细信息
          _itemDetails(),
          // 不同磨损度价格
          if (appearanceList != null)
            ItemAppearance(
              appearanceList: appearanceList!,
              marketHashName: _marketHashName,
              exteriorShort: detailItem!.exteriorShort.toString(),
              currency: detailItem!.currencyLocal,
              callBack: (String item) {
                _marketHashName = item;
                resetData(true);
              },
            ),
          // 分割线
          const Divider(
            height: 20,
            thickness: 1,
            color: AppColors.listingSplit,
          ),
          // 在售数量、求购 FIXME: 内测阶段为了过首次审核屏蔽非中文的求购按钮
          (false && Platform.isIOS && Intl.getCurrentLocale() != "zh")
              ? Container()
              : _itemWantToBuy(),
        ]),
      ),
      // 选项卡
      Container(
        color: AppColors.colorFFF,
        width: double.infinity,
        child: CustomTabBar(
          onTap: (tab) {
            if (!UserModel.isLogin()) {
              NavigatorUtils.push(
                context,
                LoginRoute(),
              );
              return;
            }
          },
          isScrollable: true,
          controller: _tabController,
          tabs: _tabContentList.map((e) => Tab(text: e['name'])).toList(),
        ),
      ),
      const Divider(
        height: 1,
      ),
      Expanded(
        flex: 1,
        child: _body(),
      ),
    ]);
  }

  // 物品图、name、参考价格
  Widget _itemDetails() {
    if (detailItem == null) {
      return Text(S.current.placeholderInvalidDataMsg);
    }

    final coverSize = Size(
      AccessoryImageDimens.w210.customFit,
      AccessoryImageDimens.hW210.customFit,
    );

    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 物品图
          SizedBox(
            width: coverSize.width,
            height: coverSize.height,
            child: AccessorySimpleCover(
              url: detailItem?.showIconUrl ?? '',
              appId: detailItem?.appId,
              rarityColor: showRarityStrColor(detailItem?.rarityColor),
              borderRadius: const BorderRadius.all(
                Radius.circular(2),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 11.0),
              child: Container(
                constraints: BoxConstraints(minHeight: coverSize.height),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 物品名称
                    Text(
                      detailItem!.localMarket ?? '',
                      maxLines: 2,
                      softWrap: false,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 26.customFit,
                        color: AppColors.color000,
                        fontWeight: fontWeightBold,
                      ),
                    ),
                    _buildReferencePriceWidget(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 构建参考价组件
  Widget _buildReferencePriceWidget() {
    final widgetsList = [
      IconFont(
        IconNames.icon_steam_1,
        size: 12,
        color: '#656B70',
      ),
      Gaps.hGap4,
      Text(
        S.current.referencePrice,
        style: TextStyle(
          color: AppColors.grayText,
          fontSize: 24.customFit,
        ),
      ),
    ];

    // 价格无效
    bool priceInvalid = true;
    if (detailItem != null) {
      final steamPrice = detailItem?.steamPrice ?? 0;
      if (steamPrice > 0) {
        priceInvalid = false;
      }
    }

    if (priceInvalid) {
      widgetsList.add(Text(
        '-',
        style: TextStyle(color: AppColors.grayText, fontSize: 20.customFit),
      ));
    } else {
      widgetsList.addAll([
        GetPriceShowWidget(
          price: detailItem?.localSteamPrice,
          priceSize: 24,
          currency: detailItem!.currencyLocal,
          currencySize: 24,
        ),
        Text(
          '（',
          style: TextStyle(color: AppColors.grayText, fontSize: 20.customFit),
        ),
        GetPriceShowWidget(
          color: AppColors.grayText,
          price: detailItem?.steamPrice,
          priceSize: 20,
          currency: detailItem!.currency,
          currencySize: 20,
          fontWeight: null,
        ),
        Text(
          '）',
          style: TextStyle(color: AppColors.grayText, fontSize: 20.customFit),
        )
      ]);
    }

    // 防止超出
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: GestureDetector(
        child: Row(
          children: widgetsList,
        ),
        onTap: () {
          final url =
              "https://steamcommunity.com/market/listings/730/${Uri.encodeFull(_marketHashName)}";
          NavigatorUtils.push(
            context,
            BrowserPageRoute(
              title: S.current.steamMarket,
              url: url,
            ),
          );
        },
      ),
    );
  }

  // 我要求购
  Widget _itemWantToBuy() {
    return Padding(
      padding: const EdgeInsets.only(left: 15, right: 15, bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 15, right: 10),
                child: Column(
                  children: [
                    Text(
                      formatShowNum(detailItem!.sellVolume),
                      style: const TextStyle(
                        color: AppColors.color000,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      S.current.currentSelling,
                      softWrap: true,
                      maxLines: 1,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          color: Color(0xFF707478), fontSize: 10),
                    ),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(left: 15, right: 15),
                child: SizedBox(
                  width: 1,
                  height: 35,
                  child: DecoratedBox(
                    decoration: BoxDecoration(color: AppColors.listingSplit),
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 10, right: 10),
                  child: Column(
                    children: [
                      Text(
                        formatShowNum(detailItem!.wantedVolume),
                        style: const TextStyle(
                          color: AppColors.color000,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        S.current.currentWanting,
                        softWrap: true,
                        maxLines: 1,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFF707478),
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          YellowButtonWidget(
            text: S.current.wantToBuy,
            width: 74,
            height: 30,
            onPressed: () async {
              EventTrackerSelling.clickMallSellingWantBtn();

              /// 条件检查
              final checker = RequirementChecker.only(items: [
                RequirementItem.account,
                RequirementItem.steamTradeLink,
                RequirementItem.steamGuard,
              ]);
              final processor = await checker.check();
              if (processor != null) {
                processor.process(context, BusinessTypeEnum.want);
                return;
              }
              NavigatorUtils.push(
                context,
                WantCreationPageRoute(
                    marketHashName: detailItem!.marketHashName),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _body() {
    return TabBarView(
      physics: !UserModel.isLogin()
          ? const NeverScrollableScrollPhysics()
          : const AlwaysScrollableScrollPhysics(),
      controller: _tabController,
      children: [
        AccessorySellingPage(
          key: _sellingListKey,
          marketHashName: _marketHashName,
          activityCode: _activityCode,
          zeroBuyActivity: _zeroBuyActivity,
          needFilter: detailItem?.isFilter ?? true,
        ),
        WantToBuy(marketHashName: _marketHashName),
        PriceTrend(marketHashName: _marketHashName),
        TransactionHistory(marketHashName: _marketHashName),
      ],
    );
  }

  Future<int> neverEndingFuture(int number) async {
    await Future.delayed(Duration(seconds: number));
    if (number == 2) {
      // throw '抛出错误';
    }
    return number;
  }

  Future<void> _initPageData() async {
    final requestHashName = _marketHashName;
    final marketApi = BaseNetWork.instance.openapi.getMarketApi();
    // 物品详情
    final requestDetail =
        marketApi.marketItemDetail(marketHashName: requestHashName);
    // 价格列表
    final requestLowPrice = marketApi.lowPrice(name: requestHashName);

    try {
      final responses = await Future.wait([requestDetail, requestLowPrice]);
      if (responses.length != 2) {
        throw '加载出错';
      } else {
        final respDetail = responses[0] as Response<PackSteamItem>;
        final respLowPrice =
            responses[1] as Response<PackListAppModelsSchemasMarketLowPriceOut>;
        // 详情解析成功，才进行其他的解析
        // 解析详情
        if (respDetail.data!.code == 0) {
          final data = respDetail.data!.data!;
          detailItem = data;

          // 解析价格列表
          if (respLowPrice.data!.code == 0) {
            final data = respLowPrice.data!.data!.toList();
            if (data.isNotEmpty) {
              appearanceList = data;
            } else {
              appearanceList = null;
            }
          }
        }
      }
    } catch (e) {
      Log.d(e);
    }
  }

  /*
  改变收藏状态
  flag 目标收藏状态
   */
  void _changeCollectState(bool flag) async {
    // 这个判断一定要加，涉及到关注成功后的id添加
    String marketHashName = "";
    try {
      marketHashName = detailItem!.marketHashName!;
    } catch (e) {
      Log.d(e);
    }
    context.showLoading();
    try {
      final api = BaseNetWork.instance.openapi.getMeApi();
      final AddFollowClass addFollowClass = AddFollowClass((m) {
        m.marketHashName = marketHashName;
        m.action = flag ? 0 : 1;
      });
      Response<PackBool> resp =
          await api.followClass(addFollowClass: addFollowClass);
      if (resp.statusCode == 200 && resp.data!.code == 0) {
        if (resp.data?.data == true) {
          overallFollowClassIdsModel.uploadClassCollectState(
              marketHashName, flag);
          EventTrackerSelling.spuCollect(marketHashName, flag);
          if (flag) {
            toastInfo(S.current.webCollectionSuccess);
          } else {
            toastInfo(S.current.webCancelCollection);
          }
        }
      } else {
        final showMsg = resp.data?.msg;
        if (showMsg != null) {
          toastInfo(showMsg);
        }
      }
    } catch (e) {
      toastInfo(S.current.loadErrorTryAgainLater);
      Log.d(e);
    }
    context.hideLoading();
  }

  /*
  格式化显示的数量（超过999显示999+）
  num 数量
   */
  String formatShowNum(int? num) {
    final result = num ?? 0;
    String resultStr = '';
    if (result > 999) {
      resultStr = '999+';
    } else {
      resultStr = '$result';
    }
    return resultStr + S.current.piece;
  }
}

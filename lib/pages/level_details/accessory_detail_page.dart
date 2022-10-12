import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/env_config.dart';
import 'package:cs2go_app/events/buy_success_event.dart';
import 'package:cs2go_app/events/market_not_exist_event.dart';
import 'package:cs2go_app/events/modify_price_event.dart';
import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/extensions/build_context.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/mixins/buy_transaction_observer_mixin.dart';
import 'package:cs2go_app/models/error_custom_init.dart';
import 'package:cs2go_app/models/follow_market_ids_model.dart';
import 'package:cs2go_app/models/model_extension/extension_seller.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/level_details/model/goods_detail_data.dart';
import 'package:cs2go_app/pages/level_details/model/goods_detail_data_market.dart';
import 'package:cs2go_app/pages/level_details/model/goods_detail_data_steam_inventory.dart';
import 'package:cs2go_app/pages/order/mixin/buy_mixin.dart';
import 'package:cs2go_app/pages/stocks/model/selling_inventory.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/share_link_builder.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/tool/event_tracker_context.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:cs2go_app/utils/tool/event_tracker_router_observer.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/share/share_button.dart';
import 'package:cs2go_app/widgets/share/share_content.dart';
import 'package:cs2go_app/widgets/skeleton/skeleton_accessory_detail.dart';
import 'package:cs2go_app/widgets/slivers.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:openapi/openapi.dart' as Openapi;
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

/// 统一跳转物品详情页面
/// context 上下文
/// appAsset 用于请求上架过的物品
/// hashName 用于请求上架过的物品(上架的dqf物品，需要物品的marketHashName)
/// steamAppAsset 用于请求未上架过的物品
/// fromMarket 来自在架市场
void turnToSecondaryDetails(
    {required BuildContext context,
    required String? appAsset,
    required String? hashName,
    required String? steamAppAsset,
    bool? fromMarket}) async {
  NavigatorUtils.push(
    context,
    SecondaryDetailsRoute(
        appAsset: appAsset,
        hashName: hashName,
        steamAppAsset: steamAppAsset,
        fromMarket: fromMarket),
  );
}

/// 单个饰品详情
class SecondaryDetails extends StatefulWidget {
  /// 用于请求上架过的物品
  final String? appAsset;

  /// 用于请求上架过的物品(上架的dqf物品，需要物品的marketHashName)
  final String? hashName;

  /// 用于请求未上架过的物品，或者不知道有没有上架(例如成交历史里边的供应订单，物品没有上架过，只能通过库存信息获取详细信息)
  final String? steamAppAsset;

  // 来自市场，此时不需要前往市场按钮
  final bool? fromMarket;

  // 通过路由拼接参数跳转只关心id，不关心fromMarket（全部显示）
  const SecondaryDetails(
      {Key? key,
      @QueryParam("appAsset") required this.appAsset,
      @QueryParam("hashName") required this.hashName,
      @QueryParam("steamAppAsset") required this.steamAppAsset,
      this.fromMarket})
      : super(key: key);

  @override
  State<SecondaryDetails> createState() => _SecondaryDetailsState();
}

class _SecondaryDetailsState extends State<SecondaryDetails>
    with BuyMixin, BuyTransactionObserverMixin {
  // 用于页面数据异步初始化
  late Future<void>? _calculation;

  // 数据是否初始化成功
  bool initDataSuc = false;

  // 饰品通过接口返回是404，表示饰品不存在，用于区分饰品名称无效导致的饰品无效，展示特定提示，支持刷新
  bool goodsState404 = false;

  // 饰品信息
  late GoodsDetailData model;

  // 卖家信息
  Openapi.Seller? sellerMsg;

  // 解析状态
  String resolveAccept = S.current.parsingToPrepare;

  /// 监听改价成功通知
  late final StreamSubscription<ModifyPriceEvent> priceChangeSubscription;

  /// 用户进入该页面后，该饰品是否可用。
  /// 比如，购买成功后无法再次购买；
  /// 购买时服务器返回404，不可购买
  bool _available = true;

  @override
  void initState() {
    super.initState();
    _calculation = _initPageData();
    priceChangeSubscription = eventBusUtil.on((event) async {
      if (event.appAssets != model.appAsset) {
        return;
      }
      setState(() {
        _calculation = _initPageData();
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
    priceChangeSubscription.cancel();
  }

  @override
  onPayItemNotFound(MarketNotExistEvent event) {
    if (event.appAsset == model.appAsset) {
      _markUnavailable();
    }
  }

  @override
  onPaySuccess(BuySuccessEvent event) {
    if (event.appAsset == model.appAsset) {
      _markUnavailable();
    }
  }

  _markUnavailable() {
    _available = false;
    setState(() {});
  }

  Future<void> _initPageData() async {
    String realAppAsset = "";

    /// 获取在架物品详情
    bool getMarketDetail = false;

    /// 获取Steam库存物品详情
    bool getSteamItemDetail = false;
    if (widget.appAsset != null) {
      getMarketDetail = true;
      realAppAsset = widget.appAsset ?? "";
    }
    if (widget.steamAppAsset != null) {
      getSteamItemDetail = true;
      realAppAsset = widget.steamAppAsset ?? "";
    }
    if (realAppAsset.isEmpty) {
      throw ErrorCustomInit(S.current.invalidGoods);
    }

    // 解析饰品详情
    try {
      if (getMarketDetail) {
        final respGoods = await BaseNetWork.instance.openapi
            .getMarketApi()
            .marketInfo(
                appAsset: realAppAsset, marketHashName: widget.hashName);
        if (respGoods.statusCode == 200 && respGoods.data!.code == 0) {
          final result = respGoods.data?.data;
          if (result != null && result.id > 0) {
            initDataSuc = true;
            model = GoodsDetailDataMarket(result);
            print(model.viewStatus);
            if (model.viewStatus == 1) {
              resolveAccept = S.current.parsingOngoing;
            }
          } else {
            throw ErrorCustomInit(S.current.invalidGoods);
          }
        } else {
          throw ErrorCustomInit(S.current.invalidGoods);
        }
      } else if (getSteamItemDetail) {
        final respGoods = await BaseNetWork.instance.openapi
            .getSteamInventoryApi()
            .getSteamInventoryDetail(appAsset: realAppAsset);
        if (respGoods.statusCode == 200 && respGoods.data!.code == 0) {
          final result = respGoods.data?.data;
          if (result != null && result.id > 0) {
            initDataSuc = true;
            model = GoodsDetailDataSteamInventory(result);

            /// 解析状态：0-未解析 1-3d解析中 2-3d解析完成 3-2d解析中 4-2d解析完成 5-全部解析完成
            if (model.viewStatus == 1) {
              resolveAccept = S.current.parsingOngoing;
            }
          } else {
            throw ErrorCustomInit(S.current.invalidGoods);
          }
        } else {
          throw ErrorCustomInit(S.current.invalidGoods);
        }
      }
    } catch (e) {
      // 接口报错(找不到物品)
      if (e is DioError && e.response?.statusCode == 404) {
        goodsState404 = true;
        throw ErrorCustomInit(S.current.invalidGoods);
      } else {
        rethrow;
      }
    }

    // 解析商家详情(解析不到卖家，不展示错误)
    if (initDataSuc) {
      final sellerId = model.accountId;
      if (sellerId != null && sellerId > 0) {
        try {
          final respSellerInfo = await BaseNetWork.instance.openapi
              .getAccountApi()
              .sellerInfo(sellerId: sellerId);
          final result = respSellerInfo.data?.data;
          if (result != null && result.id > 0) {
            sellerMsg = result;
          }
        } catch (e) {
          Log.d('获取不到卖家信息$e');
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Provider(
      create: (BuildContext context) =>
          EventTrackerContext(page: PageNameEnum.skuDetail),
      lazy: false,
      child: Consumer<EventTrackerContext>(
        builder: (
          BuildContext context,
          EventTrackerContext value,
          Widget? child,
        ) {
          updateEventTrackerUsedContext(context);
          return Scaffold(
            // backgroundColor: AppColors.colorFFF,
            appBar: AppBar(
              leading: const CustomBackButton(),
              backgroundColor: AppColors.colorFFF,
              elevation: 0,
              title: Text(S.current.goodsDetail),
              centerTitle: true,
              actions: [
                if (widget.fromMarket != true)
                  GestureDetector(
                    onTap: () {
                      if (!initDataSuc) {
                        return;
                      }
                      NavigatorUtils.push(
                        context,
                        AccessoryCategoryDetailPageRoute(
                          marketHashName: model.marketHashName.toString(),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.only(right: 16),
                      child: Center(
                          child: Text(
                        S.current.commonBtnTitleToMarket,
                        style: const TextStyle(
                            fontSize: 14,
                            color: AppColors.color000,
                            fontWeight: fontWeightMedium),
                      )),
                    ),
                  ),
                if (initDataSuc == true)
                  ShareButton(
                    theme: ShareButtonTheme.dark,
                    rightPadding: 16,
                    provider: () {
                      return ShareContent(
                          title: model.name,
                          url: widget.appAsset != null
                              ? ShareLinkBuilder.buildMarketAppAssetLink(
                                  widget.appAsset!, widget.hashName)
                              : widget.steamAppAsset != null
                                  ? ShareLinkBuilder
                                      .buildMarketSteamAssetItemLink(
                                          widget.steamAppAsset!)
                                  : '',
                          current: getCurrentRoutePath(context.router));
                    },
                  ),
              ],
            ),
            body: FutureBuilder(
              future: _calculation,
              builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
                if (snapshot.connectionState == ConnectionState.none ||
                    snapshot.connectionState == ConnectionState.waiting) {
                  // return showPlaceholderLoading(
                  //   context: context,
                  // );
                  return SkeletonAccessoryDetail();
                } else {
                  if (snapshot.hasError) {
                    if (snapshot.error is ErrorCustomInit) {
                      final error = snapshot.error as ErrorCustomInit;
                      if (goodsState404) {
                        if (widget.appAsset != null) {
                          eventBusUtil.emit(
                              MarketNotExistEvent(appAsset: widget.appAsset!));
                        }
                        return showPlaceholderInvalidGoods(
                            context: context,
                            onTap: () {
                              context.router.pop();
                            });
                      } else {
                        return showPlaceholderInvalidData(
                            context: context, showText: error.message);
                      }
                    }
                    return showPlaceholderError(
                        context: context,
                        onTap: () {
                          setState(() {
                            _calculation = _initPageData();
                          });
                        });
                  } else {
                    return _buildContent();
                  }
                }
              },
            ),
          );
        },
      ),
    );
  }

  // 内容
  Widget _buildContent() {
    return Column(
      children: [
        Expanded(
          child: CustomScrollView(
            slivers: [
              // 封面
              singleSliverWidget(coverWidget()),
              // 基础信息
              singleSliverWidget(_buildBasicsWidget()),
              singleSliverWidget(_buildDividerWidget()),
              // 印花
              if (model.hadSticker) singleSliverWidget(_buildStickersWidget()),
              if (model.hadSticker) singleSliverWidget(_buildDividerWidget()),
              // 卖家
              if (sellerMsg != null) singleSliverWidget(_buildSellerWidget()),
              if (sellerMsg != null) singleSliverWidget(_buildDividerWidget()),

              // 描述信息
              ..._buildAdditionalWidget(),
              // 来源
              // singleSliverWidget(_buildSourceWidget()),
              // singleSliverWidget(_buildDividerWidget()),
            ],
          ),
        ),
        // 底部工具栏
        if (model.isCanBuy && _available) _buildBottomActionWidget()
      ],
    );
  }

  // 顶部封面组件
  Widget coverWidget() {
    return AspectRatio(
      aspectRatio: 100 / 65.6, // 横纵比(小图)
      // aspectRatio: 100 / 113.86, // 横纵比(大图)
      child: Stack(
        children: [
          InkWell(
            child: Container(
                padding: const EdgeInsets.all(16),
                height: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    // image: Assets.images.my.backgroundPic,
                    image: model.view2dPositive != null
                        ? ExactAssetImage(Assets.images.view2dPositiveBg.path)
                        : ExactAssetImage(Assets.images.accessoryBg.path),
                    fit: BoxFit.cover,
                  ),
                ),
                child: NetImage(
                  fit: model.view2dPositive != null
                      ? BoxFit.cover
                      : BoxFit.contain,
                  url: model.view2dPositive != null
                      ? model.view2dPositive
                      : model.showIconUrl,
                )),
            onTap: () {
              // 显示2D图片
              if (model.view2d != null && model.viewStatus == 4) {
                showDialog(
                  context: context,
                  barrierColor: Colors.black.withOpacity(0.96),
                  builder: (context) => Material(
                    child: Stack(children: [
                      Center(
                          child: ExtendedImage.network(
                        model.view2d.toString(),
                        fit: BoxFit.contain,
                        mode: ExtendedImageMode.gesture,
                        initGestureConfigHandler: (state) {
                          return GestureConfig(
                            minScale: 0.9,
                            animationMinScale: 0.7,
                            maxScale: 3.0,
                            animationMaxScale: 3.5,
                            speed: 1.0,
                            inertialSpeed: 100.0,
                            initialScale: 1.0,
                            inPageView: false,
                            initialAlignment: InitialAlignment.center,
                          );
                        },
                        loadStateChanged: (ExtendedImageState state) {
                          switch (state.extendedImageLoadState) {
                            case LoadState.loading:
                              return Image(
                                width: duSetRadiusSize(232),
                                image: AssetImage(
                                    Assets.images.loadingCommon.path),
                              );
                            case LoadState.failed:
                              return Text(
                                S.current.imageLoadingFailed.toString(),
                                style: const TextStyle(color: Colors.white),
                              );
                            case LoadState.completed:
                              // TODO: Handle this case.
                              break;
                          }
                          return null;
                        },
                      )),
                      // 下载图片
                      if (model.view2d != null)
                        Positioned(
                          bottom: 55.customFit,
                          left: 36.customFit,
                          child: GestureDetector(
                            onTap: () async {
                              String _imagePath = model.view2d.toString();
                              // 是否开启访问权限
                              // await Permission.storage.request().isGranted
                              if (await Permission.storage
                                  .request()
                                  .isGranted) {
                                var response = await Dio().get(_imagePath,
                                    options: Options(
                                        responseType: ResponseType.bytes));
                                final List<int> url =
                                    response.data as List<int>;
                                final result =
                                    await ImageGallerySaver.saveImage(
                                        Uint8List.fromList(url));
                                // 判断ios还是android,故需要引入 import 'dart:io';
                                if (Platform.isIOS) {
                                  if (result != null) {
                                    toastInfo(S.current.saveSuccess);
                                  } else {
                                    toastInfo(S.current.saveFailed);
                                  }
                                } else {
                                  if (result != null) {
                                    toastInfo(S.current.saveSuccess);
                                  } else {
                                    toastInfo(S.current.saveFailed);
                                  }
                                }
                              }
                            },
                            child: Container(
                              width: 54.customFit,
                              height: 54.customFit,
                              margin: const EdgeInsets.only(top: 0),
                              decoration: BoxDecoration(
                                color: AppColors.fromHex('#000000', alpha: 0.5),
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(4)),
                              ),
                              padding: const EdgeInsets.all(6),
                              child: IconFont(
                                IconNames.icon_download,
                                size: 30,
                                color: '#FFFFFF',
                              ),
                            ),
                          ),
                        ),
                      // 右上角关闭按钮
                      Positioned(
                        top: 55.customFit,
                        right: 36.customFit,
                        child: GestureDetector(
                          onTap: () async {
                            Navigator.pop(context);
                          },
                          child: Container(
                            width: 54.customFit,
                            height: 54.customFit,
                            margin: const EdgeInsets.only(top: 0),
                            decoration: BoxDecoration(
                              color: AppColors.fromHex('#000000', alpha: 0.5),
                              borderRadius:
                              const BorderRadius.all(Radius.circular(4)),
                            ),
                            padding: const EdgeInsets.all(8),
                            child: IconFont(
                              IconNames.icon_close,
                              size: 1,
                              color: '#FFFFFF',
                            ),
                          ),
                        ),
                      ),
                    ]),
                    type: MaterialType.transparency,
                  ),
                );
              }
            },
          ),
          // 屏蔽解析功能
          if (model.exteriorValue != null && (model.viewStatus == 0 ||
              model.viewStatus == 1))
            Positioned(
              top: 8,
              left: 8,
              child: GestureDetector(
                onTap: () async {
                  /// 解析状态：0-未解析 1-3d解析中 2-3d解析完成 3-2d解析中 4-2d解析完成 5-全部解析完成
                  if (model.viewStatus == 1 ||
                      resolveAccept == S.current.parsingOngoing) {
                    return;
                  }
                  resolveAccept = S.current.parsingOngoing;
                  toastInfo(S.current.waitAMoment);
                  setState(() {});
                  // 解析饰品
                  final api = BaseNetWork.instance.openapi.getInspectApi();
                  try {
                    final Response<Openapi.PackBool> res = await api.inspectDo(
                        appAsset: model.appAsset,
                        marketHashName: model.marketHashName,
                        actionLink: model.actionLink);
                    if (res.statusCode == 200 && res.data!.code == 0) {}
                  } catch (e) {
                    Log.e(e);
                  }
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.fromHex('#000000', alpha: 0.5),
                    borderRadius: const BorderRadius.all(Radius.circular(2)),
                  ),
                  padding:
                      const EdgeInsets.symmetric(vertical: 4, horizontal: 15),
                  child: Text(
                    resolveAccept,
                    style:
                        TextStyle(fontSize: 22.customFit, color: Colors.white),
                  ),
                ),
              ),
            ),

          /// 3D入口
          /// 解析状态：0-未解析 1-3d解析中 2-3d解析完成 3-2d解析中 4-2d解析完成 5-全部解析完成
          if (model.viewStatus == 2 ||
              model.viewStatus == 3 ||
              model.viewStatus == 4)
            Positioned(
              top: 0,
              right: 0,
              child: GestureDetector(
                onTap: () async {
                  String url =
                      "${Env.envConfig.webBaseUrl}/3d?appAsset=${model.appAsset.asUriQuery}";
                  if (model.marketHashName != null) {
                    url += "&hashName=${model.marketHashName!.asUriQuery}";
                  }
                  print(url);
                  NavigatorUtils.push(
                    context,
                    BrowserPageRoute(
                      url: url,
                      title: model.name,
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  child: IconFont(
                    IconNames.icon_s_3_d,
                    size: 37.customFit,
                    color: '#FFFFFF',
                  ),
                ),
              ),
            ),
          // if (model.hadSticker)
          //   Positioned(
          //       bottom: 0,
          //       left: 0,
          //       right: 0,
          //       child: Row(
          //         mainAxisAlignment: MainAxisAlignment.end,
          //         children: model.stickerJson
          //             .map((p0) => coverDecalsWidget(p0))
          //             .toList(),
          //       ))
        ],
      ),
    );
  }

  // 封面组件内的贴纸Item
  Widget coverDecalsWidget(Openapi.SteamInventorySticker sticker) {
    return Container(
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(50), //圆角度数
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
              color: AppColors.colorFFF,
              child: Text(
                '${sticker.wear}%',
                style: const TextStyle(fontSize: 11),
              ),
            ),
          ),
          Gaps.vGap4,
          SizedBox(
            width: 30,
            height: 30,
            child: NetImage(url: sticker.img),
          )
        ],
      ),
    );
  }

  // 构建基础信息视图
  Widget _buildBasicsWidget() {
    List<Widget> widgets = [
      // 名称
      Text(
        model.name ?? '',
        style: const TextStyle(
            fontWeight: fontWeightBold,
            fontSize: 15,
            color: AppColors.color333),
      ),
      // 改名信息
      if (model.nameFlag != null && model.nameFlag!.isNotEmpty)
        Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            color: AppColors.colorF5,
            borderRadius: BorderRadius.all(Radius.circular(2)),
          ),
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
          child: Text.rich(
              TextSpan(children: [
                WidgetSpan(
                    child: Container(
                  height: 15,
                  width: 15,
                  child: Center(
                    child: IconFont(
                      IconNames.icon_gaiming_02,
                      size: 12,
                    ),
                  ),
                )),
                WidgetSpan(
                    child: SizedBox(
                  width: 5,
                )),
                TextSpan(
                  text: '${S.current.nameTags}：${model.nameFlag}',
                )
              ]),
              style: TextStyle(
                  fontSize: 11, color: AppColors.primaryYellow, height: 1.5)),
        ),
      // 磨损度
      if (model.exteriorValue != null)
        AccessoryAbrasion(
          value: model.exteriorValue?.toDouble() ?? 0,
          enableText: true,
          textFontSize: 12,
        ),
      // 图案模板
      if (model.paintSeed != null)
        RichText(
          text: TextSpan(
            style: const TextStyle(fontSize: 12, color: AppColors.color666),
            children: [
              TextSpan(text: '${S.current.paintSeed}：'),
              TextSpan(
                text: model.paintSeed.toString(),
                style: const TextStyle(color: AppColors.color333),
              ),
            ],
          ),
        ),
      // 皮肤编号
      if (model.paintIndex != null)
        RichText(
          text: TextSpan(
            style: const TextStyle(fontSize: 12, color: AppColors.color666),
            children: [
              TextSpan(text: '${S.current.skinNumber}：'),
              TextSpan(
                text: model.paintIndex.toString(),
                style: const TextStyle(color: AppColors.color333),
              ),
              // 款式
              if (model.phaseName != null && model.phaseName!.isNotEmpty)
                TextSpan(
                  text: ' (${model.phaseName})',
                  style: const TextStyle(color: AppColors.color333),
                )
            ],
          ),
        ),
    ];
    List<Widget> showWidgets = [];
    for (final item in widgets) {
      showWidgets.add(item);
      if (item != widgets.last) {
        showWidgets.add(Gaps.vGap10);
      }
    }
    return Container(
      padding: const EdgeInsets.all(16),
      color: AppColors.colorFFF,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: showWidgets,
      ),
    );
  }

  // 构建印花列表信息视图
  Widget _buildStickersWidget() {
    List<Widget> widgets = <Widget>[
      // 印花标题
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            model.isCharacter == true
                ? S.current.clothChapter
                : S.current.stickers,
            style: const TextStyle(
                color: Colors.black, fontSize: 13, fontWeight: fontWeightBold),
          ),
          // 屏蔽印花刷新功能
          // BtnCustomWidget(
          //   title: '刷新印花',
          //   minWidth: 0,
          //   height: 0,
          //   titleSize: 8,
          //   titleFontWeight: fontWeightMedium,
          //   padding: EdgeInsets.symmetric(vertical: 2, horizontal: 6),
          //   onPressed: () {
          //     Log.d('刷新印花');
          //   },
          // ),
        ],
      ),
    ];
    // 添加印花列表
    widgets.addAll(model.stickerJson
        .map((item) => _buildStickersItemWidget(item, onTap: () {
              // 物品有效
              final hashNameEffective = item.marketHashName != null &&
                  item.marketHashName!.isNotEmpty;
              // 物品在全量表
              final itemIdEffective = item.itemId != null && item.itemId! > 0;
              if (hashNameEffective && itemIdEffective) {
                NavigatorUtils.push(
                  context,
                  AccessoryCategoryDetailPageRoute(
                    marketHashName: item.marketHashName!,
                  ),
                );
              } else {
                toastInfo(S.current.goodsUnableToTrade);
              }
            }))
        .toList());
    List<Widget> showWidgets = [];
    for (final item in widgets) {
      showWidgets.add(item);
      if (item != widgets.last) {
        showWidgets.add(Gaps.vGap10);
      }
    }
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.white,
      child: Column(
        children: showWidgets,
      ),
    );
  }

  // 构建印花、收藏品列表Item信息视图
  // onTap 点击事件回调
  Widget _buildStickersItemWidget(Openapi.SteamInventorySticker sticker,
      {GestureTapCallback? onTap}) {
    final double itemHeight = 54;
    return CustomGestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 72,
            height: itemHeight,
            color: AppColors.colorF5,
            child: NetImage(url: sticker.img),
          ),
          Expanded(
              child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: Container(
              constraints: BoxConstraints(minHeight: itemHeight),
              padding: EdgeInsets.symmetric(vertical: 5),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    sticker.name.toString(),
                    maxLines: 2,
                    style: TextStyle(
                        fontWeight: fontWeightBold,
                        fontSize: 24.customFit,
                        color: AppColors.color333),
                  ),
                  Gaps.vGap5,
                  if (sticker.wear != null && model.isCharacter == false)
                    Text(
                      '${S.current.stickersAbrasion}：${sticker.wear}%',
                      style: TextStyle(
                          fontSize: 20.customFit, color: AppColors.color666),
                    ),
                ],
              ),
            ),
          )),
          if (sticker.price != null &&
              sticker.price!.isNotEmpty &&
              sticker.price != '0')
            Text(
              '${sticker.price}'.insertSymbolAtStart(),
              style: const TextStyle(
                  fontWeight: fontWeightBold,
                  fontSize: 12,
                  color: AppColors.primaryYellow),
            ),
          Gaps.hGap5,
          Icon(Icons.arrow_forward_ios,
              color: AppColors.fromHex('#424242'), size: 15)
        ],
      ),
    );
  }

  // 构建印花列表信息视图
  Widget _buildSellerWidget() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: AppColors.colorFFF,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 卖家信息标题
          Text(
            S.current.sellerMsg,
            style: const TextStyle(
                color: Colors.black, fontSize: 13, fontWeight: fontWeightBold),
          ),
          Gaps.vGap10,
          Container(
            color: AppColors.colorF5,
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  color: const Color(0xFFF9FBFA),
                  child: Row(
                    children: [
                      ClipOval(
                        child: NetImage(
                          width: 18,
                          height: 18,
                          fit: BoxFit.cover,
                          placeholder:
                              Assets.images.my.defaultAvatar.toImageProvider,
                          url: model.userAvatar,
                        ),
                      ),
                      Gaps.hGap5,
                      Expanded(
                        child: Text(
                          model.userName ?? '',
                          style: const TextStyle(
                              fontSize: 12, color: AppColors.color666),
                        ),
                      ),
                      Gaps.hGap5,
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: RichText(
                              text: TextSpan(
                                style: const TextStyle(
                                    fontSize: 12, color: AppColors.color666),
                                children: [
                                  TextSpan(text: S.current.totalSell),
                                  TextSpan(
                                    text: ' ${sellerMsg?.showSellTotalNum} ',
                                    style: const TextStyle(
                                        color: AppColors.color000,
                                        fontWeight: fontWeightBold),
                                  ),
                                  TextSpan(text: S.current.piece),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      Gaps.vGap10,
                      Row(
                        children: [
                          Expanded(
                            child: RichText(
                              text: TextSpan(
                                style: const TextStyle(
                                    fontSize: 12, color: AppColors.color666),
                                children: [
                                  TextSpan(
                                      text: '${S.current.sevenSendSucRate} '),
                                  TextSpan(
                                    text: sellerMsg
                                        ?.showDeliverySuccessRateSevenDays,
                                    style: const TextStyle(
                                        color: AppColors.color000,
                                        fontWeight: fontWeightBold),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      Gaps.vGap10,
                      Row(
                        children: [
                          Expanded(
                            child: RichText(
                              text: TextSpan(
                                style: const TextStyle(
                                    fontSize: 12, color: AppColors.color666),
                                children: [
                                  TextSpan(text: '${S.current.sevenSendTime} '),
                                  TextSpan(
                                    text:
                                        '${sellerMsg?.showDeliveryTimeSevenDays}',
                                    style: const TextStyle(
                                        color: AppColors.color000,
                                        fontWeight: fontWeightBold),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      Gaps.vGap10,
                      Row(
                        children: [
                          Expanded(
                            child: RichText(
                              text: TextSpan(
                                style: const TextStyle(
                                    fontSize: 12, color: AppColors.color666),
                                children: [
                                  TextSpan(
                                      text: '${S.current.thirtySendSucRate} '),
                                  TextSpan(
                                    text: sellerMsg
                                        ?.showDeliverySuccessRateThirtyDays,
                                    style: const TextStyle(
                                        color: AppColors.color000,
                                        fontWeight: fontWeightBold),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      Gaps.vGap10,
                      Row(
                        children: [
                          Expanded(
                            child: RichText(
                              text: TextSpan(
                                style: const TextStyle(
                                    fontSize: 12, color: AppColors.color666),
                                children: [
                                  TextSpan(
                                      text: '${S.current.thirtySendTime} '),
                                  TextSpan(
                                    text:
                                        '${sellerMsg?.showDeliveryTimeThirtyDays}',
                                    style: const TextStyle(
                                        color: AppColors.color000,
                                        fontWeight: fontWeightBold),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  // 构建附加信息视图（描述）
  List<Widget> _buildAdditionalWidget() {
    List<Widget> widgetsList = [];
    List<Widget> showContentList = [];

    // 解析html类型的描述
    String htmlDesc = "";
    final descriptionsList = model.descriptionsList;
    if (descriptionsList != null && descriptionsList.isNotEmpty) {
      // 添加分组的内容
      descriptionsList.forEach((element) {
        String colorStyle = "";
        if (element.color != null && element.color!.isNotEmpty) {
          colorStyle = 'style="color: #${element.color}"';
        }
        htmlDesc = htmlDesc +
            '<p class="desc" ${colorStyle}>' +
            element.value +
            '</p>';
      });
      // 添加整体包裹的div
      htmlDesc =
          '<div class="ornament-desc" style="color: #666666; font-size: 12px">' +
              htmlDesc +
              '</div>';
      // 属性描述标题
      showContentList.add(Text(
        S.current.propertyDescription,
        style: const TextStyle(
            color: Colors.black, fontSize: 13, fontWeight: fontWeightBold),
      ));
      showContentList.add(
        Gaps.vGap10,
      );
      showContentList.add(HtmlWidget(
        htmlDesc,
      ));
    }
    if (showContentList.isNotEmpty) {
      widgetsList.add(singleSliverWidget(Container(
        color: AppColors.colorFFF,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: showContentList,
        ),
      )));
      widgetsList.add(singleSliverWidget(_buildDividerWidget()));
    }
    return widgetsList;
  }

  // 创建分割线
  Widget _buildDividerWidget() {
    return Gaps.vGap5;
  }

  // 创建底部工作栏
  Widget _buildBottomActionWidget() {
    return Container(
      padding: EdgeInsets.only(bottom: duPaddingBottom(context)),
      decoration: const BoxDecoration(
          color: AppColors.colorFFF,
          border: Border(
            top: BorderSide(color: AppColors.colorF5, width: .5),
          )),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
        child: Row(
          children: [
            Expanded(
              child: RichText(
                text: TextSpan(
                  style: const TextStyle(
                      fontSize: 16, color: AppColors.primaryYellow),
                  children: [
                    TextSpan(
                      text: model.currency.toCurrencySymbol(),
                    ),
                    TextSpan(
                      text: '${model.price ?? 0}',
                      style: const TextStyle(
                          fontSize: 18, fontWeight: fontWeightBold),
                    ),
                  ],
                ),
              ),
            ),
            // GestureDetector(
            // onTap: _changeCollectState,
            // child: Padding(
            // padding:
            // const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
            // Ta人上架并且不是dqf物品时，才显示关注按钮
            Visibility(
              visible: !defaultUserModel.isMe(model.accountId) &&
                  !model.isNotUserGoods,
              child: Consumer<FollowMarketIdsModel>(
                builder: (BuildContext context, value, Widget? child) {
                  bool hadFollow = value.isFollowed(appAsset: widget.appAsset);
                  return GestureDetector(
                    onTap: () {
                      _changeCollectState(!hadFollow);
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(right: 16),
                      child: Container(
                        constraints: const BoxConstraints(minWidth: 50),
                        child: Column(
                          children: [
                            IconFont(
                              hadFollow
                                  ? IconNames.icon_collection_1
                                  : IconNames.icon_collection,
                              size: 15,
                            ),
                            Text(
                              hadFollow
                                  ? S.current.hadFollow
                                  : S.current.follow,
                              style: TextStyle(
                                  color: AppColors.fromHex('#626B77'),
                                  fontSize: 10),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Visibility(
              visible: !defaultUserModel.isMe(model.accountId),
              // 按钮_购买
              child: BtnCustomWidget(
                title: S.current.commonBtnTitleBuy,
                titleSize: 13,
                titleFontWeight: fontWeightMedium,
                titleColor: AppColors.colorFFF,
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 30),
                onPressed: () async {
                  // 上报点击购买
                  EventTrackerBuy.clickMallSellingBuyBtn(
                      fromPage: PageNameEnum.skuDetail,
                      hashName: model.marketHashName,
                      weaponType: model.categoryType,
                      hadLogin: defaultUserModel.hasUser);

                  var success = false;
                  // 购买dqf物品
                  if (model.isNotUserGoods) {
                    success = await buyDQFMarket(
                        fromPage: PageNameEnum.spuDetail,
                        marketHashName: model.marketHashName ?? "",
                        asset: model.appAsset,
                        price: model.price?.toDouble() ?? 0,
                        currency: model.currencyLocal,
                        activityCode: null);
                  }
                  // 购买普通上架物品
                  else {
                    success = await buyMarket(
                      fromPage: PageNameEnum.skuDetail,
                      asset: model.appAsset,
                      price: model.price?.toDouble() ?? 0,
                      currency: model.currencyLocal,
                    );
                  }

                  if (success) {
                    _markUnavailable();
                  }
                },
              ),
              // 按钮_改价
              replacement: BtnCustomWidget(
                title: S.current.commonBtnTitleChangePrice,
                titleSize: 13,
                titleFontWeight: fontWeightMedium,
                titleColor: AppColors.primaryYellow,
                backgroundColor: Colors.transparent,
                borderColor: AppColors.primaryYellow,
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 30),
                onPressed: () {
                  Openapi.Market? modifyPriceData =
                      model.originalData as Openapi.Market?;
                  if (modifyPriceData != null) {
                    final route = ModifyPricePageRoute(
                      items: [SellingInventory(modifyPriceData)],
                    );
                    NavigatorUtils.push(context, route);
                  }
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  /*
  改变收藏状态
   */
  void _changeCollectState(bool flag) async {
    context.showLoading();
    try {
      final api = BaseNetWork.instance.openapi.getMeApi();
      final Openapi.AddFollowAsset addFollowAsset = Openapi.AddFollowAsset((m) {
        m.appAsset = model.appAsset;
        m.action = flag ? 0 : 1;
      });
      Response<Openapi.PackBool> resp =
          await api.followMarket(addFollowAsset: addFollowAsset);
      if (resp.statusCode == 200 && resp.data!.code == 0) {
        Log.d('执行完收藏操作');
        if (resp.data?.data == true) {
          overallFollowMarketIdsModel.uploadMarketCollectState(
              model.appAsset, flag);
        }
        if (flag) {
          toastInfo(S.current.webFocusSuccess);
        } else {
          toastInfo(S.current.webCancelFocus);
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
  获取百分比(获取的是用1减去之后的百分比)
  molecule 分子
  denominator 分母
   */
  String getPercentage(int? molecule, int? denominator) {
    if (molecule == null ||
        molecule <= 0 ||
        denominator == null ||
        denominator <= 0) {
      return '100%';
    }
    double percentage = (1 - (molecule / denominator)) * 100;
    return '$percentage%';
  }
}

import 'dart:async';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/models/config_store.dart';
import 'package:cs2go_app/pages/home/widgets/advertisement.dart';
import 'package:cs2go_app/pages/home/widgets/suggestion_market_list.dart';
import 'package:cs2go_app/pages/home/widgets/swiper.dart';
import 'package:cs2go_app/pages/market/model/market_list_item_model.dart';
import 'package:cs2go_app/pages/order/order_status_enum.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/widget_utils.dart';
import 'package:cs2go_app/widgets/build_universal_widget.dart';
import 'package:cs2go_app/widgets/custom_refresh_header.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:openapi/openapi.dart' as swiper_model;
import 'package:pull_to_refresh/pull_to_refresh.dart';

class HomeDate {
  final List<swiper_model.Swiper> swiper;
  final List<MarketListItemModel> market;

  HomeDate(this.swiper, this.market);
}

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with AutomaticKeepAliveClientMixin {
  late TextEditingController _controller;

  HomeDate? homeData;

  Future<void>? _controllerData;

  late Timer timer;

  //是否允许上拉
  final bool _enablePullUp = false;

  //刷新加载控制器
  final RefreshController _refreshController =
      RefreshController(initialRefresh: false);

  // 改变状态
  void _onRefresh() {
    ConfigStore.update();
    _getAllData().then((value) {
      setState(() {
        _refreshController.refreshCompleted();
      });
    }).catchError((e) {
      _refreshController.refreshCompleted();
      Log.d(e.toString());
    });
    // _getAllData().then((value) { _refreshController.refreshCompleted()) };
  }

  void _onLoading() async {}

  @override
  void initState() {
    super.initState();
    _controllerData = _getAllData();
    _setTextEditingController();
    timer = Timer(
      const Duration(milliseconds: 0),
      () async {
        final api = getOpenapi().getOrderApi();
        try {
          Response<PackListAbcOrder> resp = await api.incompleteOrderLog();
          if (resp.statusCode == 200) {
            final result = resp.data!.data!.toList();
            // orderStatus == 2：待发货
            // type == 4：售卖
            // type == 5：求购
            if (result.isNotEmpty) {
              if (result[0].orderStatus == 2 && result[0].type == 4) {
                AppDialog(
                  title: '出售待发货',
                  contentWidgets: [
                    Center(
                      child: Column(
                        children: [
                          const Text('您当前有 出售 待发货的订单'),
                          RichText(
                            text: const TextSpan(
                              text: '请前往',
                              style: TextStyle(color: Color(0xff333333)),
                              children: [
                                TextSpan(
                                  text: '「我的出售」',
                                  style:
                                      TextStyle(color: AppColors.primaryYellow),
                                ),
                                TextSpan(
                                  text: '发货',
                                  style: TextStyle(color: Color(0xff333333)),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    )
                  ],
                  actions: [
                    AppDialogAction.cancel(
                      title: '立即发货',
                      onTap: () {
                        // final route = StocksManagerPageRoute(
                        //     defaultTab: StocksManagerPageTab.waiting);
                        // NavigatorUtils.push(context, route);

                        NavigatorUtils.push(
                            context,
                            BuyLogPageRoute(
                                orderBySell: true,
                                orderFilterType: OrderStatusEnum.waitSend));
                        Navigator.pop(context, false);
                      },
                    ),
                    AppDialogAction.confirm(
                      onTap: () {
                        Navigator.pop(context, false);
                      },
                    ),
                  ],
                ).present(context);
              } else if (result[0].orderStatus == 2 && result[0].type == 5) {
                AppDialog(
                  title: '供应待发货',
                  contentWidgets: [
                    const Center(child: Text('您当前有 供应求购 待发货的订单'))
                  ],
                  actions: [
                    AppDialogAction.cancel(
                      title: '立即发货',
                      onTap: () {
                        // final route = StocksManagerPageRoute(
                        //     defaultTab: StocksManagerPageTab.waiting);
                        // NavigatorUtils.push(context, route);

                        NavigatorUtils.push(
                            context,
                            BuyLogPageRoute(
                                orderBySell: true,
                                orderFilterType: OrderStatusEnum.waitSend));
                        Navigator.pop(context, false);
                      },
                    ),
                    AppDialogAction.confirm(
                      onTap: () {
                        Navigator.pop(context, false);
                      },
                    ),
                  ],
                ).present(context);
              }
            }
          }
        } catch (e) {
          Log.e(e);
        }
      },
    );
  }

  @override
  void dispose() {
    super.dispose();
    timer.cancel();
    _controller.dispose();
  }

  _setTextEditingController() {
    String textValue = "";
    _controller = TextEditingController.fromValue(
      TextEditingValue(
        // 设置内容
        text: textValue,
        // 保持光标在最后
        selection: TextSelection.fromPosition(
          TextPosition(
              affinity: TextAffinity.downstream, offset: textValue.length),
        ),
      ),
    );
  }

  @override
  // ignore: must_call_super
  Widget build(BuildContext context) {
    return Theme(
        data: Theme.of(context).copyWith(
          scaffoldBackgroundColor: Colors.transparent,
        ),
        child: Stack(
          children: [
            getHomePageBackground(),
            Scaffold(
              body: FutureBuilder<void>(
                future: _controllerData,
                builder: (BuildContext context, AsyncSnapshot<void> snapshot) {
                  if (snapshot.connectionState == ConnectionState.none ||
                      snapshot.connectionState == ConnectionState.waiting) {
                    return showPlaceholderLoading(context: context);
                  } else {
                    if (homeData == null) {
                      return showPlaceholderError(
                        context: context,
                        onTap: () {
                          setState(() {
                            _controllerData = _getAllData();
                          });
                        },
                      );
                    } else {
                      return Column(
                        children: [
                          SizedBox(
                            height: duPaddingTop(context),
                          ),
                          SizedBox(
                            height: navBarHeight(context),
                            child: Row(
                              children: [
                                Expanded(
                                  child: SearchWidget(
                                    controller: _controller,
                                    hiddenBorder: true,
                                    onEditingClick: (value) {
                                      NavigatorUtils.push(
                                          context, SearchIndexPageRoute());
                                    },
                                  ),
                                ),
                                buildAppBarActionBtnOffer(context),
                                buildAppBarActionBtnMessage(context),
                              ],
                            ),
                          ),
                          Expanded(
                            child: SmartRefresher(
                              //允许下拉
                              enablePullDown: true,
                              //允许上拉加载
                              enablePullUp: _enablePullUp,
                              //控制器
                              controller: _refreshController,
                              header: const CustomRefreshHeader(),
                              // footer: Text('1'),
                              //刷新回调方法
                              onRefresh: _onRefresh,
                              //加载下一页回调
                              onLoading: _onLoading,
                              child: ListView(
                                children: [
                                  // 轮播图
                                  SwiperPage(data: homeData!.swiper),
                                  // 推荐位
                                  // 广告推荐位
                                  const AdvertisementPage(),
                                  // 推荐物品
                                  SuggestionMarketList(data: homeData!.market),
                                ],
                              ),
                            ),
                          )
                        ],
                      );
                    }
                  }
                },
              ),
            )
          ],
        ));
  }

// 轮播图
  Future<List<swiper_model.Swiper>> getSwiperList() async {
    final api = getOpenapi().getConfigApi();
    final Response<swiper_model.PackListAbcSwiper> res =
        await api.swiperConfig();
    if (res.statusCode == 200 && res.data!.code == 0) {
      final data = res.data!.data!.toList();
      return data;
    }
    return [];
  }

// 精选饰品
  Future<List<MarketListItemModel>> getMarketList() async {
    final api = getOpenapi().getMarketApi();
    Response<PageSteamItem> resp = await api.filterItem(size: 10);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      final result = resp.data!.items.asList();
      List<MarketListItemModel> realResult =
          result.map((e) => MarketListItemModel(e)).toList();
      return realResult;
    }
    return [];
  }

  Future<void> _getAllData() async {
    final resp = await Future.wait([
      getSwiperList(),
      getMarketList(),
    ]);
    homeData = HomeDate(
      resp[0] as List<swiper_model.Swiper>,
      resp[1] as List<MarketListItemModel>,
    );
  }

  @override
  // ignore: todo
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}

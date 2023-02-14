import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/mixins/game_select_state_mixin.dart';
import 'package:cs2go_app/mixins/user_observer_mixin.dart';
import 'package:cs2go_app/models/config_store.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/home/widgets/last_trade.dart';
import 'package:cs2go_app/pages/home/widgets/section.dart';
import 'package:cs2go_app/pages/home/widgets/suggestion_market_list.dart';
import 'package:cs2go_app/pages/home/widgets/swiper.dart';
import 'package:cs2go_app/pages/login/model/login_data.dart';
import 'package:cs2go_app/pages/market/model/market_list_item_model.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/provider/game_select.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/system_message_model.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/routes/routers_login.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:cs2go_app/utils/reconnective_mixin.dart';
import 'package:cs2go_app/utils/todo_list/system_message_manager.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/widget_utils.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/btn_nav_bar_game_change.dart';
import 'package:cs2go_app/widgets/build_universal_widget.dart';
import 'package:cs2go_app/widgets/custom_app_bar/blank_app_bar.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:cs2go_app/widgets/custom_refresh_header.dart';
import 'package:cs2go_app/widgets/small_horn.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart' as openapi;
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class HomeData {
  // 轮播图
  List<openapi.Swiper> swiper;

  // 运营位列表
  List<openapi.Swiper> operationPositionList;

  // 总成交数量
  int? totalOrderNum;

  // 最近订单列表
  List<RecentOrder> recentOrdersList;

  HomeData(
      {required this.swiper,
      required this.operationPositionList,
      required this.recentOrdersList,
      this.totalOrderNum});
}

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with
        AutomaticKeepAliveClientMixin,
        UserObserverMixin,
        NetworkAutoReconnectMixin,
        GameSelectStateMixin {
  final _scrollController = ScrollController();

  // 背景视图透明度
  double backgroundOpacity = 0;

  // 用于控制背景透明度刷新
  final StreamController<double> _streamController = StreamController<double>();
  late TextEditingController _controller;

  HomeData? homeData;

  /// 底部引导登录视图的高度
  final double bottomGuideLoginHeight = 44;

  /// 精选饰品列表Model
  final HomeRecommendListModel listModel = HomeRecommendListModel();

  Future<void>? _controllerData;

  /// 是否允许上拉（登录之后才能加载更多）
  bool get _enablePullUp => defaultUserModel.hasUser;

  /// 手动关闭登录引导
  bool manualCloseLoginGuide = false;

  /// 显示底部登录引导（没有登录&没有手动关闭）
  bool get _showBottomLoginGuide =>
      !defaultUserModel.hasUser && !manualCloseLoginGuide;

  @override
  onUserLogin(LoginData user) {
    _onRefresh();
  }

  @override
  reloadDataByGameSelected() {
    _onRefresh();
  }

  @override
  onNetworkConnectionChanged(from, to) {
    if (from == ConnectivityResult.none && to != ConnectivityResult.none) {
      _onRefresh();
    }
  }

  // 改变状态
  void _onRefresh() {
    _getAllData().then((value) {
      setState(() {
        listModel.refreshController.refreshCompleted();
      });
    }).catchError((e) {
      listModel.refreshController.refreshCompleted();
      Log.d(e.toString());
    });
    // _getAllData().then((value) { listModel.refreshController.refreshCompleted()) };
  }

  @override
  void initState() {
    super.initState();

    /// 添加滑动监听
    _scrollController.addListener(_scrollerListener);
    _controllerData = _getAllData();
    _setTextEditingController();
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
    _scrollController.dispose();
  }

  void _scrollerListener() {
    var scrollY = _scrollController.position.pixels;

    backgroundOpacity = scrollY / 100;
    if (backgroundOpacity < 0) backgroundOpacity = 0;
    if (backgroundOpacity > 1) backgroundOpacity = 1;

    _streamController.add(backgroundOpacity);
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
            affinity: TextAffinity.downstream,
            offset: textValue.length,
          ),
        ),
      ),
    );
  }

  @override
  // ignore: must_call_super
  Widget build(BuildContext context) {
    return Selector<SystemMessageProvider, SmallHornDataModel?>(
        selector: (_, systemMessage) => systemMessage.smallHornHome,
        builder: (_, smallHornData, child) {
          return Consumer<UserModel>(
              builder: (BuildContext context, user, Widget? child) {
            return Theme(
                data: Theme.of(context).copyWith(
                  scaffoldBackgroundColor: Colors.transparent,
                ),
                child: Container(
                    color: Colors.white,
                    child: Stack(
                      children: [
                        getHomePageBackground(),
                        ProviderWidget<HomeRecommendListModel>(
                          builder: buildContentList,
                          model: listModel,
                          // onModelReady: (model) => model.initData(),
                          autoDispose: true,
                          child: buildContentList(context, listModel, null),
                        ),
                      ],
                    )));
          });
        });
  }

  /// 创建内容列表
  Widget buildContentList(
      BuildContext context, HomeRecommendListModel model, Widget? child) {
    final smallHornData = globalSystemMessageProvider.smallHornHome;
    return Scaffold(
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
                  // 顶部搜索等组件
                  buildHomeTopBar(),
                  Expanded(
                    child: Stack(
                      children: [
                        StreamBuilder<double>(
                            initialData: 0,
                            stream: _streamController.stream,
                            builder: (context, AsyncSnapshot<double> snapshot) {
                              return Opacity(
                                  opacity: backgroundOpacity,
                                  child: Container(
                                    color: AppColors.mainBackground,
                                  ));
                            }),
                        SmartRefresher(
                          //允许下拉
                          enablePullDown: true,
                          //允许上拉加载
                          enablePullUp: _enablePullUp,
                          //控制器
                          controller: listModel.refreshController,
                          header: const CustomRefreshHeader(),
                          footer: const ClassicFooter(
                            loadStyle: LoadStyle.ShowWhenLoading,
                          ),
                          // footer: Text('1'),
                          //刷新回调方法
                          onRefresh: _onRefresh,
                          //加载下一页回调
                          onLoading: listModel.loadMore,
                          child: ListView(
                            controller: _scrollController,
                            padding: EdgeInsets.only(
                                bottom: _showBottomLoginGuide
                                    ? bottomGuideLoginHeight
                                    : 0),
                            children: [
                              Gaps.vGap8,
                              if (smallHornData != null)
                                SmallHorn(
                                  text: smallHornData.title,
                                  textColor: smallHornData.titleColor,
                                  backGroundColor:
                                      smallHornData.backgroundColor,
                                  padding: EdgeInsets.only(
                                      left: Dimens.screenPadding,
                                      right: Dimens.screenPadding,
                                      bottom: 12),
                                  onTap: () {
                                    globalSystemMessageProvider
                                        .updateSmallHornHome(null);
                                  },
                                ),
                              // 轮播图
                              if (homeData!.swiper.isNotEmpty)
                                SwiperPage(data: homeData!.swiper),

                              // 推荐位
                              // AdvertisementPage(
                              //   data: homeData!.operationPositionList,
                              // ),
                              // 专题位
                              SectionPage(
                                data: homeData!.operationPositionList,
                              ),
                              const Divider(
                                  color: AppColors.mainBackground,
                                  thickness: 10,
                                  height: 20),

                              // 最近交易
                              if (homeData!.recentOrdersList.isNotEmpty)
                                LastTrade(
                                  data: homeData!.recentOrdersList,
                                  totalOrderNum: homeData!.totalOrderNum,
                                ),
                              // 精选饰品
                              SuggestionMarketList(data: listModel.list),
                            ],
                          ),
                        ),
                        // 展示登录引导
                        if (_showBottomLoginGuide == true)
                          buildBottomGuideLoginWidget()
                      ],
                    ),
                  )
                ],
              );
            }
          }
        },
      ),
    );
  }

  /// 创建底部引导登录的组件
  Widget buildBottomGuideLoginWidget() {
    return Positioned(
        left: 0,
        bottom: 0,
        right: 0,
        child: Container(
          color: AppColors.fromHex('#000000', alpha: 0.7),
          height: bottomGuideLoginHeight,
          child: Row(
            children: [
              // 关闭按钮
              CustomGestureDetector(
                onTap: () {
                  setState(() {
                    manualCloseLoginGuide = true;
                  });
                },
                child: Container(
                  height: double.infinity,
                  padding: const EdgeInsets.symmetric(
                      horizontal: Dimens.screenPadding),
                  child: IconFont(
                    IconNames.icon_close,
                    color: '#FFFFFF',
                    size: 9,
                  ),
                ),
              ),
              // 文案
              Expanded(
                  child: Text(
                S.current.loginLookMoreRemind,
                softWrap: false,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: AppColors.colorFFF, fontSize: 12),
              )),
              // 登录按钮
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  BtnCustomWidget(
                    title: S.current.loginAtOnce,
                    titleColor: AppColors.colorFFF,
                    titleSize: 10,
                    padding:
                        const EdgeInsets.symmetric(vertical: 5, horizontal: 14),
                    minHeight: 10,
                    onPressed: () {
                      // 没有登录触发登录
                      if (!UserModel.isLogin()) {
                        NavigatorUtils.pushNamed(
                            context, LoginRouteNames.login);
                      }
                    },
                  )
                ],
              ),
              const SizedBox(
                width: Dimens.screenPadding,
              ),
            ],
          ),
        ));
  }

  /// 创建导航位置组件
  Widget buildHomeTopBar() {
    return BlankAppBar(
      context: context,
      backgroundColor: Colors.transparent,
      horizontalFull: true,
      child: Row(
        children: [
          Expanded(
            child: SearchWidget(
              controller: _controller,
              inputBgColor: Colors.white,
              onEditingClick: (value) {
                NavigatorUtils.push(context, SearchIndexPageRoute());
              },
            ),
          ),
          buildAppBarActionBtnMessage(context),
          BtnNavBarGameChange(
            superContext: context,
          ),
        ],
      ),
    );
  }

  // 获取附加信息
  Future<void> getAdditionalData() async {
    await Future.wait([getSwiperList(), getRecentOrders()]).then((value) {
      try {
        // 解析轮播图
        final swiperResp = value[0] as List<Swiper>?;

        // 解析最近订单
        final recentOrdersResp = value[1] as openapi.RecentOrderSummary?;

        // null 代表请求失败（包括网络错误及服务器错误）
        if (swiperResp != null && recentOrdersResp != null) {
          // 解析轮播图
          // **status** | **int** | 状态, 0：enable  1:disable 2:左下侧 3:右下侧 4:专题列表|
          final swiperList =
              swiperResp.where((element) => element.status < 2).toList();
          // 运营位临时列表(筛选出符合条件的)
          // final operationPositionTMPList = swiperResp
          //     .where((element) => (element.status == 2 || element.status == 3))
          //     .toList();
          // 1.0.17 运营位改为专题页
          List<openapi.Swiper> operationPositionList =
              swiperResp.where((element) => (element.status == 4)).toList();
          // 最终的运营位列表
          // List<openapi.Swiper> operationPositionList = [];
          // 添加专题内容
          // for (int i = 0; i < operationPositionTMPList.length; i++) {
          //   final element = operationPositionTMPList[i];
          //   if (element.status == 2) {
          //     operationPositionList.add(element);
          //     break;
          //   }
          // }
          // 添加右侧内容
          // for (int i = 0; i < operationPositionTMPList.length; i++) {
          //   final element = operationPositionTMPList[i];
          //   if (element.status == 3) {
          //     operationPositionList.add(element);
          //     break;
          //   }
          // }
          // 如果不是2个就不显示
          // if (operationPositionList.length != 2) {
          //   operationPositionList.clear();
          // }

          // 解析最近成交订单
          final recentOrdersList = recentOrdersResp.recent?.toList() ?? [];

          homeData = HomeData(
              swiper: swiperList,
              operationPositionList: operationPositionList,
              recentOrdersList: recentOrdersList,
              totalOrderNum: recentOrdersResp.total);
        }
      } catch (e) {
        Log.e(e);
      }
    });
    return;
  }

  // 轮播图
  Future<List<Swiper>?> getSwiperList() async {
    try {
      Response<PackListAbcSwiper> resp =
          await BaseNetWork.instance.openapi.getConfigApi().swiperConfig();
      if (resp.statusCode == 200 && resp.data!.code == 0) {
        final list = resp.data!.data?.asList();
        return list;
      }
    } catch (_) {}
    return null;
  }

  // 最近成交
  Future<openapi.RecentOrderSummary?> getRecentOrders() async {
    try {
      Response<PackRecentOrderSummary> resp =
          await BaseNetWork.instance.openapi.getOrderApi().recentOrders();
      if (resp.statusCode == 200 && resp.data!.code == 0) {
        return resp.data?.data;
      }
    } catch (_) {}
    return null;
  }

  Future<void> _getAllData() async {
    await Future.wait([
      getAdditionalData(),
      listModel.refresh(),
    ]);

    ConfigStore.update();
  }

  @override
  bool get wantKeepAlive => true;
}

/// 首页推荐列表加载Model
class HomeRecommendListModel
    extends ViewStateRefreshListModel<MarketListItemModel> {
  @override
  int get pageSize => 10;

  @override
  Future<List<MarketListItemModel>> loadData({int pageNum = 1}) async {
    final api = BaseNetWork.instance.openapi.getMarketApi();
    if (pageNum > 1) {
      EventTrackerHome.recommendLoadMore(pageNum);
    }
    final resp = await api.recommendItemV2(
        appId: defaultGameSelectStore.currentGame.id,
        page: pageNum,
        size: pageSize);
    if (resp.data!.code == 0) {
      final result = resp.data!.items.asList();
      List<MarketListItemModel> realResult =
          result.map((e) => MarketListItemModel(e)).toList();
      return realResult;
    }
    return [];
  }
}

import 'dart:async';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/models/config_store.dart';
import 'package:cs2go_app/pages/home/widgets/advertisement.dart';
import 'package:cs2go_app/pages/home/widgets/suggestion_market_list.dart';
import 'package:cs2go_app/pages/home/widgets/swiper.dart';
import 'package:cs2go_app/pages/market/model/market_list_item_model.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/widget_utils.dart';
import 'package:cs2go_app/widgets/build_universal_widget.dart';
import 'package:cs2go_app/widgets/custom_refresh_header.dart';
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
  final _scrollController = ScrollController();

  // 背景视图透明度
  double backgroundOpacity = 0;

  // 用于控制背景透明度刷新
  final StreamController<double> _streamController = StreamController<double>();
  late TextEditingController _controller;

  HomeDate? homeData;

  Future<void>? _controllerData;

  //是否允许上拉
  final bool _enablePullUp = false;

  //刷新加载控制器
  final RefreshController _refreshController =
      RefreshController(initialRefresh: false);

  // 改变状态
  void _onRefresh() {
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
                                    insets: const EdgeInsets.only(
                                      left: Dimens.gap15,
                                      right: Dimens.gap5,
                                      bottom: 5.5,
                                      top: 5.5,
                                    ),
                                  ),
                                ),
                                // buildAppBarActionBtnOffer(context),
                                buildAppBarActionBtnMessage(context),
                                Gaps.hGap5,
                              ],
                            ),
                          ),
                          Expanded(
                            child: Stack(
                              children: [
                                StreamBuilder<double>(
                                    initialData: 0,
                                    stream: _streamController.stream,
                                    builder: (context,
                                        AsyncSnapshot<double> snapshot) {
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
                                  controller: _refreshController,
                                  header: const CustomRefreshHeader(),
                                  // footer: Text('1'),
                                  //刷新回调方法
                                  onRefresh: _onRefresh,
                                  //加载下一页回调
                                  onLoading: _onLoading,
                                  child: ListView(
                                    controller: _scrollController,
                                    children: [
                                      Gaps.vGap8,
                                      // 轮播图
                                      SwiperPage(data: homeData!.swiper),

                                      // 推荐位
                                      // 广告推荐位
                                      const AdvertisementPage(),
                                      // 推荐物品
                                      SuggestionMarketList(
                                          data: homeData!.market),
                                    ],
                                  ),
                                )
                              ],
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
    final api = BaseNetWork.instance.openapi.getConfigApi();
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
    final api = BaseNetWork.instance.openapi.getMarketApi();
    Response<PageSteamItem> resp = await api.recommendItem(size: 10);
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
    ConfigStore.update();
  }

  @override
  bool get wantKeepAlive => true;
}

import 'dart:async';

import 'package:badges/badges.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/home/widgets/advertisement.dart';
import 'package:cs2go_app/pages/home/widgets/swiper.dart';
import 'package:cs2go_app/pages/market/model/market_list_item_model.dart';
import 'package:cs2go_app/pages/market/widgets/ornaments_card.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/pages/stocks/stocks_manager.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/widgets/app_dialog.dart';
import 'package:cs2go_app/widgets/custom_refresh_header.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:openapi/openapi.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class HomePage extends StatefulWidget {
  HomePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

Future<List<MarketListItemModel>?> getMarketList() async {
  final api = getOpenapi().getMarketApi();
  try {
    Response<PageMarket> resp = await api.filterMarket();
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      final result = resp.data!.items.asList();
      List<MarketListItemModel> realResult =
          result.map((e) => MarketListItemModel(e)).toList();
      return realResult;
    }
  } catch (e) {
    print(e);
  }
  return null;
}

class _HomePageState extends State<HomePage>
    with AutomaticKeepAliveClientMixin {
  late TextEditingController _controller;

  // 用于页面数据异步初始化
  Future<List<MarketListItemModel>?>? _calculation;

  late Timer timer;

  //是否允许上拉
  bool _enablePullUp = false;

  //刷新加载控制器
  RefreshController _refreshController =
      RefreshController(initialRefresh: false);

  void _onRefresh() {
    getMarketList();
    // 关闭下拉刷新
    _refreshController.refreshCompleted();
  }

  void _onLoading() async {}

  @override
  void initState() {
    _calculation = getMarketList();
    super.initState();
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
            if (result.length > 0) {
              if (result[0].orderStatus == 2 && result[0].type == 4) {
                AppDialog(
                  title: '出售待发货',
                  contentWidgets: [
                    Center(
                      child: Column(
                        children: [
                          Text('您当前有 出售 待发货的订单'),
                          RichText(
                            text: TextSpan(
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
                        final route = StocksManagerPageRoute(
                            defaultTab: StocksManagerPageTab.waiting);
                        NavigatorUtils.push(context, route);
                        Navigator.pop(context, false);
                      },
                    ),
                    AppDialogAction.confirm(
                      onTap: () {
                        Navigator.pop(context, false);
                      },
                    ),
                  ],
                ).present(context).then((v) => print('你点击了$v'));
              } else if (result[0].orderStatus == 2 && result[0].type == 5) {
                AppDialog(
                  title: '供应待发货',
                  contentWidgets: [Center(child: Text('您当前有 供应求购 待发货的订单'))],
                  actions: [
                    AppDialogAction.cancel(
                      title: '立即发货',
                      onTap: () {
                        final route = StocksManagerPageRoute(
                            defaultTab: StocksManagerPageTab.waiting);
                        NavigatorUtils.push(context, route);
                        Navigator.pop(context, false);
                      },
                    ),
                    AppDialogAction.confirm(
                      onTap: () {
                        Navigator.pop(context, false);
                      },
                    ),
                  ],
                ).present(context).then((v) => print('你点击了$v'));
              }
            }
          }
        } catch (e) {}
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
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text('首页'),
          centerTitle: true,
          actions: [
            IconButton(
              onPressed: () {
                NavigatorUtils.pushNamed(context, RouteName.myMessages);
              },
              icon: Badge(
                position: BadgePosition.topEnd(top: -6, end: -3),
                badgeContent: Text(
                  '3',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
                child: IconButton(
                  icon: IconFont(IconNames.icon_news),
                  onPressed: () {
                    print('消息');
                  },
                ),
              ),
            ),
          ],
        ),
        body: _buildContentView(),
      ),
    );
  }

  Widget _buildContentView() {
    return SmartRefresher(
      //允许下拉
      enablePullDown: true,
      //允许上拉加载
      enablePullUp: _enablePullUp,
      //控制器
      controller: _refreshController,
      header: CustomRefreshHeader(),
      footer: RefresherFooter(),
      //刷新回调方法
      onRefresh: _onRefresh,
      //加载下一页回调
      onLoading: _onLoading,
      child: ListView(
        scrollDirection: Axis.vertical,
        children: [
          // 搜索
          SearchWidget(
            controller: _controller,
            onEditingClick: (value) {
              NavigatorUtils.push(context, SearchIndexPageRoute());
            },
          ),
          // 轮播图
          SwiperPage(),
          // 推荐位
          // 广告推荐位
          AdvertisementPage(),
          // 精选饰品
          FutureBuilder(
            future: _calculation,
            builder: (BuildContext context,
                AsyncSnapshot<List<MarketListItemModel>?> snapshot) {
              if (snapshot.connectionState == ConnectionState.none ||
                  snapshot.connectionState == ConnectionState.waiting) {
                return Container(
                  height: 200,
                  child: Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primaryYellow,
                    ),
                  ),
                );
              } else {
                if (snapshot.hasError) {
                  return Center(
                    child: Text('页面初始化错误'),
                  );
                } else {
                  return buildBody(context, snapshot.data);
                }
              }
            },
          )
        ],
      ),
    );
  }

  Widget buildBody(BuildContext context, summery) {
    return Container(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            Row(
              children: [
                Text(
                  '精选饰品',
                  style: TextStyle(
                    color: Colours.titleFontWeightBold,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                // Expanded(
                //   child: Text(''), // 中间用Expanded控件
                // ),
                // Container(
                //   child: InkWell(
                //     child: Text(
                //       '更多',
                //       style: TextStyle(
                //         color: Colours.titleTitleBold,
                //         fontSize: 12,
                //       ),
                //     ),
                //     onTap: () {},
                //   ),
                // ),
              ],
            ),
            // 物品列表
            summery == null || summery.length == 0
                ? Center(
                    child: Text('暂无数据'),
                  )
                : Container(
                    margin: EdgeInsets.only(top: 10),
                    child: AlignedGridView.count(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: summery.length,
                      // 一行的个数
                      crossAxisCount: 2,
                      // 物品之间的距离
                      crossAxisSpacing: 10,
                      // 物品底部的距离
                      mainAxisSpacing: 10,
                      itemBuilder: (context, index) {
                        MarketListItemModel item = summery[index];
                        return buildMarket(context, item);
                      },
                    ),
                  )
          ],
        ),
      ),
    );
  }

  Widget buildMarket(BuildContext context, MarketListItemModel item) {
    return OrnamentsCard(
      item: item,
      onTap: () {
        NavigatorUtils.push(
          context,
          LevelDetailsRoute(
            itemId: item.base.itemId!,
            name: item.base.name.toString(),
            exterior: item.base.exterior.toString(),
            marketHashName: item.base.marketHashName.toString(),
          ),
        );
      },
    );
  }

  @override
  // ignore: todo
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}

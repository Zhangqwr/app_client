import 'dart:async';

import 'package:badges/badges.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/home/dialog.dart';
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
import 'package:flutter_swiper/flutter_swiper.dart';
import 'package:openapi/openapi.dart';
import 'package:url_launcher/url_launcher.dart';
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

// Future<List<MarketListItemModel>?> incompleteOrderList() async {
//   final api = getOpenapi().getOrderApi();
//   try {
//     Response<PageOrder> resp = await api.incompleteOrderLog();
//     if (resp.statusCode == 200 && resp.data!.code == 0) {
//       final result = resp.data!.items.asList();
//       print(result);
//     }
//   } catch (e) {
//     print(e);
//   }
//   return null;
// }

class _HomePageState extends State<HomePage>
    with AutomaticKeepAliveClientMixin {
  late TextEditingController _controller;

  late Timer timer;

  List<Image> imgs = [
    //建立了一个图片数组
    Image.network(
      "https://game-data-ocean.oss-cn-hangzhou.aliyuncs.com/csgo/images/banner1.png",
      fit: BoxFit.fill,
    ),
  ];
  List bannerList = [
    {
      'name': '饰品目录',
      'icon': Assets.images.home.catalogue.path,
      'textColor': Color(0xFF0080F8),
      'backgroundColor': Color(0x260080F8),
      'url': 'https://www.baidu.com'
    },
    {
      'name': '热门推荐',
      'icon': Assets.images.home.recommend.path,
      'textColor': Color(0xFFFF8F36),
      'backgroundColor': Color(0x26FF8F36),
      'url': 'https://www.baidu.com'
    }
  ];

  List advertisement = [
    {
      'title': '注册送券',
      'dartTitle': '领50元优惠券',
      'images': Assets.images.home.register.path,
      'url': 'https://www.baidu.com'
    },
    {
      'title': '邀好友下单',
      'dartTitle': '领取饰品礼包',
      'images': Assets.images.home.gift.path,
      'url': 'https://www.baidu.com'
    },
    {
      'title': '卖家榜单',
      'dartTitle': '每月实时更新',
      'images': Assets.images.home.poundList.path,
      'url': 'https://www.baidu.com'
    }
  ];

  //是否允许上拉
  bool _enablePullUp = false;

  //刷新加载控制器
  RefreshController _refreshController =
      RefreshController(initialRefresh: false);

  void _onRefresh() async {
    getMarketList();
    // 关闭下拉刷新
    _refreshController.refreshCompleted();
  }

  void _onLoading() async {}

  @override
  void initState() {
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
          _buildSwiperView(),
          // 推荐位
          _buildBannerView(),
          // 广告推荐位
          _buildAdvertisementView(),
          // 精选饰品
          FutureBuilder(
            future: getMarketList(),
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
                  print(snapshot.data);
                  return buildBody(context, snapshot.data);
                }
              }
            },
          )
        ],
      ),
    );
  }

  // 轮播图
  Widget _buildSwiperView() {
    return Container(
      height: 163,
      margin: EdgeInsetsDirectional.only(top: 15),
      child: Swiper(
        itemBuilder: (BuildContext context, int index) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(8.0), //弧度
            child: imgs[index],
          );
        },
        itemCount: imgs.length,
        autoplay: true,
        pagination: new SwiperPagination(),
        viewportFraction: 0.8,
        scale: 0.9,
        onTap: (index) {
          const url = 'https://www.baidu.com';
          launch(url);
        },
      ),
    );
  }

  // 推荐位
  Widget _buildBannerView() {
    return GridView.count(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      //水平子Widget之间间距
      crossAxisSpacing: 10.0,
      //垂直子Widget之间间距
      mainAxisSpacing: 10.0,
      //GridView内边距
      padding: EdgeInsets.all(15.0),
      //一行的Widget数量
      crossAxisCount: 2,
      //子Widget宽高比例
      childAspectRatio: 3 / 1,
      //子Widget列表
      children: getWidgetList(),
    );
  }

  List<Widget> getWidgetList() {
    return bannerList.map((item) => getItemContainer(item)).toList();
  }

  Widget getItemContainer(item) {
    return Container(
        decoration: new BoxDecoration(
          color: item['backgroundColor'],
          borderRadius: BorderRadius.all(Radius.circular(8.0)),
        ),
        child: InkWell(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Image.asset(
                  item['icon'],
                  width: 45,
                  height: 45,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 6, right: 10),
                child: Text(
                  item['name'],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: item['textColor'],
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          onTap: () {
            launch(item['url']);
          },
        ));
  }

  // 广告推荐位
  Widget _buildAdvertisementView() {
    return GridView.count(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      //水平子Widget之间间距
      crossAxisSpacing: 10.0,
      //垂直子Widget之间间距
      mainAxisSpacing: 10.0,
      //GridView内边距
      padding: EdgeInsets.only(left: 15, right: 15, bottom: 15),
      //一行的Widget数量
      crossAxisCount: 3,
      //子Widget宽高比例
      childAspectRatio: 1 / 1,
      //子Widget列表
      children: getAdvertisementList(),
    );
  }

  List<Widget> getAdvertisementList() {
    return advertisement.map((item) => getItemAdvertisement(item)).toList();
  }

  Widget getItemAdvertisement(item) {
    return Container(
      decoration: new BoxDecoration(
        color: Colours.appBar_textColor,
        borderRadius: BorderRadius.all(Radius.circular(8.0)),
      ),
      child: InkWell(
        child: Padding(
          padding: const EdgeInsets.all(7),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                item['title'],
                style: TextStyle(
                  color: Colours.titleFontWeightBold,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                item['dartTitle'],
                style: TextStyle(
                  color: Colours.titleFontWeightBold,
                  fontSize: 13,
                ),
              ),
              Expanded(
                child: Text(''),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Image.asset(
                    item['images'],
                    width: 75,
                  ),
                ],
              )
            ],
          ),
        ),
        onTap: () {
          launch(item['url']);
        },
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

import 'dart:async';

import 'package:badges/badges.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/home/widgets/advertisement.dart';
import 'package:cs2go_app/pages/home/widgets/suggestionMarketList.dart';
import 'package:cs2go_app/pages/home/widgets/swiper.dart';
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
import 'package:openapi/openapi.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:rxdart/subjects.dart';

class HomePage extends StatefulWidget {
  HomePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with AutomaticKeepAliveClientMixin {
  late TextEditingController _controller;

  late Timer timer;

  //是否允许上拉
  bool _enablePullUp = false;

  //刷新加载控制器
  RefreshController _refreshController =
      RefreshController(initialRefresh: false);

  // 定义一个默认状态
  BehaviorSubject<bool> _refreshNotice = BehaviorSubject<bool>.seeded(false);

  // 改变状态
  void _onRefresh() {
    _refreshNotice.add(true);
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
                  NavigatorUtils.pushRoute(context, MessagesPageRoute());
                },
                icon: Badge(
                  toAnimate: false,
                  shape: BadgeShape.square,
                  borderRadius: BorderRadius.circular(9),
                  // position: BadgePosition.topEnd(top: -12, end: -20),
                  padding: EdgeInsets.all(3),
                  badgeContent: Text(
                    '99+',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold),
                  ),
                  child: IconFont(
                    IconNames.icon_news,
                    size: 17,
                  ),
                )),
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
          SwiperPage(
            refreshNotice: _refreshNotice,
            callback: () {
              // 关闭下拉刷新
              _refreshController.refreshCompleted();
            },
          ),
          // 推荐位
          // 广告推荐位
          AdvertisementPage(),
          // 推荐物品
          SuggestionMarketList(
            refreshNotice: _refreshNotice,
            callback: () {
              // 关闭下拉刷新
              _refreshController.refreshCompleted();
              setState(() {});
            },
          ),
          // TextButton(
          //   onPressed: () {
          //     print('object');
          //   },
          //   child: Text('dfsd'),
          // ),
          // GestureDetector(
          //   onTap: () {},
          // )
        ],
      ),
    );
  }

  @override
  // ignore: todo
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}

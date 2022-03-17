import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/order/order_status_enum.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/widgets/build_universal_widget.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

import 'buy_log_filter.dart';
import 'buy_log_list_item.dart';

class BuyLogModel extends ViewStateRefreshListModel<Order> {
  // 是否是出售记录（否则是购买记录）
  bool orderBySell = true;

  // 筛选参数，默认全部
  int orderStatus = 0;

  /// 搜索关键字
  String? keyword;

  @override
  Future<List<Order>> loadData({int pageNum = 1}) async {
    final api = getOpenapi().getOrderApi();
    Response<PageOrder> orderResp;
    if (orderBySell) {
      orderResp = await api.sellOrderLog(
          status: orderStatus > 0 ? orderStatus : null,
          // 本地用0表示全部，接口status为0时传null
          keyword: keyword,
          page: pageNum,
          size: pageSize);
    } else {
      orderResp = await api.buyOrderLog(
          status: orderStatus > 0 ? orderStatus : null,
          // 本地用0表示全部，接口status为0时传null
          keyword: keyword,
          page: pageNum,
          size: pageSize);
    }
    if (orderResp.statusCode == 200 && orderResp.data!.code == 0) {
      return orderResp.data!.items.asList();
    }
    return [];
  }
}

// 订单记录
class BuyLogPage extends StatefulWidget {
  const BuyLogPage({
    Key? key,
    required this.orderBySell,
    required this.orderFilterType,
    this.enableNavigationBar = true,
  }) : super(key: key);

  /// 是否是出售记录（否则是购买记录）
  final bool orderBySell;

  /// 筛查的订单类型
  final OrderStatusEnum orderFilterType;

  /// 是否开启导航栏。默认true
  final bool enableNavigationBar;

  @override
  _BuyLogPageState createState() => _BuyLogPageState();
}

class _BuyLogPageState extends State<BuyLogPage> {
  BuyLogModel model = BuyLogModel();

  // 购买记录筛选项
  final List<OrderStatusEnum> filterBuyLists = [
    OrderStatusEnum.none,
    OrderStatusEnum.waitPay,
    OrderStatusEnum.waitSend,
    OrderStatusEnum.waitReceive,
    OrderStatusEnum.tradeSuccess,
    OrderStatusEnum.tradeError
  ];

  // 出售记录筛选项
  final List<OrderStatusEnum> filterSellLists = [
    OrderStatusEnum.none,
    OrderStatusEnum.waitPay,
    OrderStatusEnum.waitSend,
    OrderStatusEnum.tradeSuccess,
    OrderStatusEnum.tradeError
  ];

  // 当前选中的筛选类型
  OrderStatusEnum currentSelectedFilterType = OrderStatusEnum.none;

  // 显示筛选类型视图
  bool showFilterTypeView = false;

  /// 搜索控制器
  late final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();

    // 设置请求对象的类型
    model.orderBySell = widget.orderBySell;
    // 设置请求的筛选项
    configFilterType(widget.orderFilterType);
  }

  @override
  void dispose() {
    super.dispose();
  }

  /*
  配置筛选条件
   */
  void configFilterType(OrderStatusEnum type) {
    currentSelectedFilterType = type;
    model.orderStatus = currentSelectedFilterType.statusCode;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: widget.enableNavigationBar
          ? AppBar(
              title: Text(widget.orderBySell ? '出售记录' : '购买记录'),
              elevation: 0.0,
              centerTitle: true,
              actions: [
                buildAppBarActionBtnOffer(context),
              ],
            )
          : null,
      backgroundColor: AppColors.appBackground,
      body: Column(
        children: <Widget>[
          SizedBox(
            height: 54,
            child: Row(
              children: [
                Expanded(
                  child: SearchWidget(
                    controller: _searchController,
                    onEditingClick: (value) {
                      NavigatorUtils.push<String>(context,
                              SearchIndexPageRoute(getKeyWorkResult: true))
                          .then((value) {
                        if (value == null) {
                          return;
                        }
                        _searchController.text = value;
                        model.keyword = _searchController.text;
                        model.refresh();
                      });
                    },
                  ),
                ),
                // IconButton(
                //   onPressed: () {
                //     setState(() {
                //       showFilterTypeView = !showFilterTypeView;
                //     });
                //   },
                //   icon: IconFont(
                //     IconNames.icon_screen,
                //     size: 12,
                //     color: showFilterTypeView ? '#FFBB34' : "#666666",
                //   ),
                // )
              ],
            ),
          ),
          Expanded(
            child: Stack(
              children: [
                // 记录列表
                ProviderWidget<BuyLogModel>(
                  builder: buildBuyLog,
                  model: model,
                  onModelReady: (model) => model.initData(),
                  autoDispose: true,
                  child: buildBuyLog(context, model, null),
                ),
                // 记录类型筛选器
                // if (showFilterTypeView)
                  // BuyLogFilter(
                  //   orderBySell: widget.orderBySell,
                  //   lists:
                  //       widget.orderBySell ? filterSellLists : filterBuyLists,
                  //   currentSelectedFilterType: currentSelectedFilterType,
                  //   onSelected: (OrderStatusEnum? item) {
                  //     setState(() {
                  //       showFilterTypeView = false;
                  //       if (item != null) {
                  //         configFilterType(item);
                  //         model.refresh();
                  //       }
                  //     });
                  //   },
                  // ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget buildBuyLog(BuildContext context, BuyLogModel model, Widget? child) {
    return CustomRefreshListWidget(
      productRealWidget: () {
        return ListView.separated(
          padding:
              EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
          itemCount: model.list.length,
          separatorBuilder: (context, index) => const Divider(
            height: 1,
          ),
          itemBuilder: (context, index) {
            Order item = model.list[index];

            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                NavigatorUtils.push(
                    context, OrderDetailPageRoute(orderId: item.orderId));
              },
              child: BuyLogListItem(
                orderBySell: widget.orderBySell,
                item: item,
              ),
            );
          },
        );
      },
      itemCount: model.list.length,
      stateModel: model,
      controller: model.refreshController,
      onRefresh: model.refresh,
      onLoading: model.loadMore,
      emptyShowImg: Assets.images.placeholder.placeholderEmptyRecord,
      emptyShowStr: '暂无订单',
    );
  }
}

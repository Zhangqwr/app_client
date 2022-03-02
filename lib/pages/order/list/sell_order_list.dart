import 'package:cs2go_app/pages/order/order_status.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/pages/stocks/widgets/deliver_item.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:flutter/material.dart';

import 'model/sell_order_list_model.dart';

/// 订单列表组件
class SellOrderList extends StatefulWidget {
  SellOrderList({Key? key, this.enableSearchBar = true, this.orderStatus})
      : super(key: key);

  final OrderStatus? orderStatus;

  /// 是否支持搜索。默认true
  final bool enableSearchBar;

  @override
  _SellOrderListState createState() => _SellOrderListState();
}

class _SellOrderListState extends State<SellOrderList> {
  late OrderListModel _model;

  /// 搜索控制器
  late TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();

    _model = OrderListModel(status: widget.orderStatus?.toInt);
  }

  @override
  Widget build(BuildContext context) {
    return ProviderWidget<OrderListModel>(
      builder: buildList,
      model: _model,
      onModelReady: (model) => model.initData(),
    );
  }

  Widget buildList(BuildContext context, OrderListModel model, Widget? child) {
    // if (model.isBusy) {
    //   return SkeletonList(
    //     length: model.list.length,
    //     builder: (context, index) => CoinRankingListItemSkeleton(),
    //   );
    // }
    // return Text("我是列表,长度：" + model.list.length.toString());
    final safeArea = MediaQuery.of(context).padding;
    return Column(
      children: [
        /// 搜索
        if (widget.enableSearchBar)
          SearchWidget(
            controller: _searchController,
            onEditingClick: (value) {
              NavigatorUtils.push<String>(
                      context, SearchIndexPageRoute(getKeyWorkResult: true))
                  .then((value) {
                if (value == null) {
                  return;
                }
                _searchController.text = value;
                _model.keyword = _searchController.text;
                _model.refresh();
              });
            },
          ),
        Expanded(
          child: CustomRefreshListWidget(
            productRealWidget: () {
              return ListView.separated(
                padding: EdgeInsets.only(bottom: safeArea.bottom),
                itemCount: model.list.length,
                separatorBuilder: (context, index) => Divider(
                  height: 1,
                ),
                itemBuilder: (context, index) {
                  final item = model.list[index];
                  return GestureDetector(
                    onTap: () {
                      NavigatorUtils.push(context,
                          OrderDetailPageRoute(orderId: item.base.orderId));
                    },
                    child: DeliverItem(
                      data: item,
                    ),
                  );
                },
              );
            },
            itemCount: model.list.length,
            stateModel: model,
            controller: model.refreshController,
            onRefresh: () {
              model.refresh();
            },
            onLoading: () {
              model.loadMore();
            },
          ),
        ),
      ],
    );
  }
}

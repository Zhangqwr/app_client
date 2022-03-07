import 'package:cs2go_app/pages/order/order_status.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/pages/stocks/model/order_deliver_adapter.dart';
import 'package:cs2go_app/pages/stocks/widgets/deliver_item.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/widgets/refresher.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

import 'model/sell_order_list_model.dart';

/// 订单列表组件
class SellOrderList extends StatefulWidget {
  const SellOrderList({Key? key, this.enableSearchBar = true, this.orderStatus})
      : super(key: key);

  final OrderStatus? orderStatus;

  /// 是否支持搜索。默认true
  final bool enableSearchBar;

  @override
  _SellOrderListState createState() => _SellOrderListState();
}

class _SellOrderListState extends State<SellOrderList>
    with AutomaticKeepAliveClientMixin {
  late OrderListModel _model;

  /// 搜索控制器
  late final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();

    _model = OrderListModel(status: widget.orderStatus?.toInt);
  }

  @override
  Widget build(BuildContext context) {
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
          child: Refresher<Order, OrderListModel>(
            builder: (BuildContext context, OrderListModel model) {
              return ListView.separated(
                padding: EdgeInsets.only(bottom: safeArea.bottom),
                itemCount: model.list.length,
                separatorBuilder: (context, index) => const Divider(
                  height: 1,
                ),
                itemBuilder: (context, index) {
                  final Order item = model.list[index];
                  return GestureDetector(
                    onTap: () {
                      NavigatorUtils.push(context,
                          OrderDetailPageRoute(orderId: item.orderId));
                    },
                    child: DeliverItem(
                      data: item,
                    ),
                  );
                },
              );
            },
            model: _model,
          ),
        ),
      ],
    );
  }

  @override
  bool get wantKeepAlive => true;
}

import 'package:cs2go_app/pages/order/list/model/want_order_list_model.dart';
import 'package:cs2go_app/pages/order/list/widgets/orders_want_receiving_item.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/widgets/refresher.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

class OrdersWantReceivingPage extends StatelessWidget with AppbarBuilder {
  const OrdersWantReceivingPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppbar(context, '等待收货'),
      body: Refresher<Order, WantOrderListModel>(
        model: WantOrderListModel(),
        builder: (BuildContext context, WantOrderListModel model) {
          return ListView.separated(
            itemBuilder: (BuildContext context, int index) {
              return OrdersWantReceivingItem(data: model.list[index]);
            },
            separatorBuilder: (BuildContext context, int index) {
              return const Divider(height: 1);
            },
            itemCount: model.list.length,
          );
        },
      ),
    );
  }
}

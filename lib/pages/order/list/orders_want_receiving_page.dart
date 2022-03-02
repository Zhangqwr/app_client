import 'package:cs2go_app/pages/order/list/model/want_order_list_model.dart';
import 'package:cs2go_app/pages/order/list/widgets/orders_want_receiving_item.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

import '../adaptive_list_view.dart';

class OrdersWantReceivingPage extends StatelessWidget with AppbarBuilder {
  const OrdersWantReceivingPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppbar(context, '等待收货'),
      body: AdaptiveListView<Wanted, WantOrderListModel>(
        model: WantOrderListModel(),
        builder: (item) {
          return OrdersWantReceivingItem(data: item);
        },
      ),
    );
  }
}

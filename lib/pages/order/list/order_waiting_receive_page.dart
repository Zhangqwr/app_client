import 'package:cs2go_app/pages/order/list/model/buy_order_list_model.dart';
import 'package:cs2go_app/pages/order/list/widgets/order_list.dart';
import 'package:cs2go_app/pages/order/order_status.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:flutter/material.dart';

class OrderWaitingReceivePage extends StatelessWidget with AppbarBuilder {
  const OrderWaitingReceivePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppbar(context, '等待收货'),
      body: OrderList(
        model: BuyOrderListModel(status: OrderStatusWaitingReceive()),
      ),
    );
  }
}

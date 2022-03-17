import 'package:cs2go_app/pages/order/list/model/sell_order_list_model.dart';
import 'package:cs2go_app/pages/order/list/widgets/order_list.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

/// 出售订单-等待发货
class SellOrderWaitingDeliverPage extends StatelessWidget with AppbarBuilder {
  static const String routeName = "orders/sell/waiting_deliver";
  const SellOrderWaitingDeliverPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppbar(context, '等待收货'),
      body: OrderList(
        model: SellOrderListModel(status: SellLogStatusEnum.waitForShip),
      ),
    );
  }
}

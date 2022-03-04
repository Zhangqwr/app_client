import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/pages/order/list/sell_order_list.dart';
import 'package:cs2go_app/pages/order/order_status.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:flutter/material.dart';

class WaitForSendingPage extends StatelessWidget with AppbarBuilder {
  const WaitForSendingPage({Key? key, this.enableNavigationBar = false})
      : super(key: key);

  final bool enableNavigationBar;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: enableNavigationBar ? buildAppbar(context, '等待发货') : null,
      backgroundColor: AppColors.appBackground,
      body: SellOrderList(
        orderStatus: OrderStatusDelivering(),
        enableSearchBar: true,
      ),
    );
  }
}

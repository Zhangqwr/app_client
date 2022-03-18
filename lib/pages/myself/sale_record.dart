import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/pages/order/list/model/sell_order_list_filter.dart';
import 'package:cs2go_app/pages/order/list/model/sell_order_list_model.dart';
import 'package:cs2go_app/pages/order/list/widgets/order_list.dart';
import 'package:cs2go_app/widgets/build_universal_widget.dart';
import 'package:flutter/material.dart';

class SaleRecord extends StatelessWidget {
  const SaleRecord({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("出售记录"),
        elevation: 0.0,
        centerTitle: true,
        actions: [
          buildAppBarActionBtnOffer(context),
        ],
      ),
      backgroundColor: AppColors.appBackground,
      body: OrderList(
        enableSearchBar: true,
        model: SellOrderListModel(filter: SellOrderFilterAll()),
      ),
    );
  }
}

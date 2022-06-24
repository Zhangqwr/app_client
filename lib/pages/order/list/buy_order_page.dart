import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/order/list/model/buy_order_list_filter.dart';
import 'package:cs2go_app/pages/order/list/model/buy_order_list_model.dart';
import 'package:cs2go_app/pages/order/list/widgets/order_list.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:flutter/material.dart';

/// 所有购买订单列表
class BuyOrderPage extends StatefulWidget with AppbarBuilder {
  static const String routeName = "/orders/buy";

  const BuyOrderPage({Key? key}) : super(key: key);

  @override
  State<BuyOrderPage> createState() => _BuyOrderPageState();
}

class _BuyOrderPageState extends State<BuyOrderPage> {
  final model = BuyOrderListModel(filter: BuyOrderFilterAll());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          widget.buildAppbar(context, S.of(context).mineMenuItemTitleBuyOrder),
      backgroundColor: AppColors.appBackground,
      body: OrderList(
        model: model,
        pageFrom: PageNameEnum.buyOrder,
      ),
    );
  }
}

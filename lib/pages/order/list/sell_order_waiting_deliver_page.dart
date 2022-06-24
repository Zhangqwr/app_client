import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/order/list/model/sell_order_list_model.dart';
import 'package:cs2go_app/pages/order/list/widgets/order_list.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:flutter/material.dart';

import 'model/sell_order_list_filter.dart';

/// 出售订单-等待发货
class SellOrderWaitingDeliverPage extends StatefulWidget with AppbarBuilder {
  static const String routeName = "/orders/sell/waiting_deliver";

  const SellOrderWaitingDeliverPage({Key? key}) : super(key: key);

  @override
  State<SellOrderWaitingDeliverPage> createState() =>
      _SellOrderWaitingDeliverPageState();
}

class _SellOrderWaitingDeliverPageState
    extends State<SellOrderWaitingDeliverPage> {
  final model =
      NeedSendSellOrderListModel(filter: SellOrderFilterWaitingDeliver());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          widget.buildAppbar(context, S.of(context).mineMenuItemTitleWaitSend),
      backgroundColor: AppColors.appBackground,
      body: OrderList(model: model, pageFrom: PageNameEnum.waitSend),
    );
  }
}

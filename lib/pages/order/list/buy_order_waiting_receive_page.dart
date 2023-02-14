import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/order/list/model/all_order_list_model.dart';
import 'package:cs2go_app/pages/order/list/model/buy_order_list_filter.dart';
import 'package:cs2go_app/pages/order/list/widgets/order_list.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:cs2go_app/widgets/btn_nav_bar_game_change.dart';
import 'package:flutter/material.dart';

/// 购买订单-等待收货
class BuyOrderWaitingReceivePage extends StatefulWidget with AppbarBuilder {
  const BuyOrderWaitingReceivePage({Key? key}) : super(key: key);

  @override
  State<BuyOrderWaitingReceivePage> createState() =>
      _BuyOrderWaitingReceivePageState();
}

class _BuyOrderWaitingReceivePageState
    extends State<BuyOrderWaitingReceivePage> {
  final model = AllOrderListModel(filter: BuyOrderFilterWaitingReceive());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: widget.buildAppbar(
        context,
        S.of(context).mineMenuItemTitleWaitReceive,
        actions: [
          BtnNavBarGameChange(
            superContext: context,
          ),
        ],
      ),
      backgroundColor: AppColors.appBackground,
      body: OrderList(model: model, pageFrom: PageNameEnum.waitReceive),
    );
  }
}

import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/order/list/model/buy_order_list_model.dart';
import 'package:cs2go_app/pages/order/list/widgets/order_list.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:cs2go_app/widgets/btn_nav_bar_game_change.dart';
import 'package:flutter/material.dart';

import 'model/buy_order_list_filter.dart';

/// 购买订单-等待报价
class BuyOrderWaitingSendTradePage extends StatefulWidget with AppbarBuilder {
  const BuyOrderWaitingSendTradePage({Key? key}) : super(key: key);

  @override
  State<BuyOrderWaitingSendTradePage> createState() =>
      _BuyOrderWaitingSendTradePageState();
}

class _BuyOrderWaitingSendTradePageState
    extends State<BuyOrderWaitingSendTradePage> {
  final model = BuyOrderListModel(filter: BuyOrderFilterWaitingSendOffer());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: widget.buildAppbar(
        context,
        S.of(context).waitOffer,
        actions: [
          BtnNavBarGameChange(
            superContext: context,
          ),
        ],
      ),
      backgroundColor: AppColors.appBackground,
      body: OrderList(model: model, pageFrom: PageNameEnum.waitOffer),
    );
  }
}

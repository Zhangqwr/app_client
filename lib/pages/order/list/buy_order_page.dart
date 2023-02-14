import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/order/list/model/buy_order_list_filter.dart';
import 'package:cs2go_app/pages/order/list/model/buy_order_list_model.dart';
import 'package:cs2go_app/pages/order/list/widgets/order_list.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:cs2go_app/widgets/btn_nav_bar_game_change.dart';
import 'package:flutter/material.dart';

/// 所有购买订单列表
class BuyOrderPage extends StatefulWidget with AppbarBuilder {
  /// 默认发送全部交易报价
  final bool? sendAllTradeOffer;

  const BuyOrderPage(
      {Key? key, @QueryParam("send_all_trade_offer") this.sendAllTradeOffer})
      : super(key: key);

  @override
  State<BuyOrderPage> createState() => _BuyOrderPageState();
}

class _BuyOrderPageState extends State<BuyOrderPage> {
  final model = BuyOrderListModel(filter: BuyOrderFilterAll());

  @override
  void initState() {
    super.initState();
    if (widget.sendAllTradeOffer == true) {
      Log.d("发送全部交易报价");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: widget.buildAppbar(
          context, S.of(context).mineMenuItemTitleBuyOrder,
          actions: [
            BtnNavBarGameChange(
              superContext: context,
            ),
          ]),
      backgroundColor: AppColors.appBackground,
      body: OrderList(
        model: model,
        pageFrom: PageNameEnum.buyOrder,
      ),
    );
  }
}

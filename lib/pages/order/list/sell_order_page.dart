import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/order/list/model/sell_order_list_filter.dart';
import 'package:cs2go_app/pages/order/list/model/sell_order_list_model.dart';
import 'package:cs2go_app/pages/order/list/widgets/order_list.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:cs2go_app/widgets/btn_nav_bar_game_change.dart';
import 'package:flutter/material.dart';

/// 出售订单
class SellOrderPage extends StatefulWidget with AppbarBuilder {
  const SellOrderPage({Key? key}) : super(key: key);

  @override
  State<SellOrderPage> createState() => _SellOrderPageState();
}

class _SellOrderPageState extends State<SellOrderPage> {
  final model = SellOrderListModel(filter: SellOrderFilterAll());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: widget.buildAppbar(
        context,
        S.of(context).mineMenuItemTitleSellingOrder,
        actions: [
          BtnNavBarGameChange(
            superContext: context,
          ),
        ],
      ),
      backgroundColor: AppColors.appBackground,
      body: OrderList(model: model, pageFrom: PageNameEnum.sellingOrder),
    );
  }
}

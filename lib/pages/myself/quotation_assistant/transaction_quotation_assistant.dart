import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/pages/myself/quotation_assistant/quotation_assistant_item.dart';
import 'package:cs2go_app/pages/order/list/model/all_order_list_model.dart';
import 'package:cs2go_app/pages/order/list/model/buy_order_list_filter.dart';
import 'package:cs2go_app/pages/order/list/model/buy_order_list_model.dart';
import 'package:cs2go_app/pages/order/list/model/sell_order_list_filter.dart';
import 'package:cs2go_app/pages/order/list/model/sell_order_list_model.dart';
import 'package:cs2go_app/pages/order/order_extension.dart';
import 'package:cs2go_app/pages/stocks/widgets/safe_area_bar.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routes_setting.dart';
import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:cs2go_app/widgets/button/button.dart';
import 'package:cs2go_app/widgets/button/setting_button.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/state_future_builder.dart';
import 'package:flutter/material.dart';
import 'package:grouped_list/grouped_list.dart';
import 'package:openapi/openapi.dart';

import '../../../generated/l10n.dart';

enum GroupType { buyer, seller, expired }

// 报价助手页面（通过机器人头像跳转进入；购买流程，出售方确认报价；求购流程，买家收货确认报价）
class TransactionQuotationAssistantPage extends StatefulWidget {
  const TransactionQuotationAssistantPage({Key? key}) : super(key: key);

  @override
  _TransactionQuotationAssistantPageState createState() =>
      _TransactionQuotationAssistantPageState();
}

class _TransactionQuotationAssistantPageState
    extends State<TransactionQuotationAssistantPage> {
  Future<List<Order>> _fetchData() async {
    final responses = await Future.wait<List<Order>>(
      [
        /// 购买订单-等待收货
        AllOrderListModel(filter: BuyOrderFilterWaitingReceive()).loadData(),

        /// 购买订单-等待报价
        BuyOrderListModel(filter: BuyOrderFilterWaitingSendOffer()).loadData(),

        /// 出售订单-等待发货
        NeedSendSellOrderListModel(filter: SellOrderFilterWaitingDeliver())
            .loadData(),
      ],
      eagerError: true,
    );
    final orders = responses.reduce((value, element) => value + element);
    return orders;
  }

  GroupType _orderGroupType(Order order) {
    return order.isFailed || order.isSuccess
        ? GroupType.expired
        : order.isBuyer
            ? GroupType.buyer
            : GroupType.seller;
  }

  String _groupTitleByOrder(Order order) {
    final type = _orderGroupType(order);
    switch (type) {
      case GroupType.buyer:
        return "收货订单（1）";
      case GroupType.seller:
        return "发货订单（1）";
      case GroupType.expired:
        return "以下报价已完成或失效";
    }
  }

  int _countByOrder(Order order, {required List<Order> inOrders}) {
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const CustomBackButton(),
        title: Text(S.current.quotationAssistant),
        actions: [
          SettingButton(
            onPressed: () => NavigatorUtils.pushNamed(
                context, SettingRouteNames.autoReceiveSetting),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: AppColors.fromHex("#FFE9DB"),
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            alignment: Alignment.centerLeft,
            child: Text(
              "1.请在令牌确认时核对steam注册日期\n2.报价检测会有延时，处理完请耐心等待",
              style:
                  TextStyle(fontSize: 10, color: AppColors.fromHex("#FF6B10")),
            ),
          ),
          Expanded(
            child: StateFutureBuilder<List<Order>>(
              future: _fetchData(),
              builder: (context, orders) {
                return GroupedListView<Order, GroupType>(
                  elements: orders,
                  groupBy: _orderGroupType,
                  sort: false,
                  itemBuilder: (context, order) {
                    return QuotationAssistantItem(item: order);
                  },
                  groupHeaderBuilder: (order) {
                    return Container(
                      height: 40,
                      padding: EdgeInsets.only(left: 15, right: 15),
                      alignment: Alignment.centerLeft,
                      child: Text(
                        _groupTitleByOrder(order),
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.color333,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  },
                  separator: Container(
                    color: Colors.white,
                    height: 1,
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    child: Divider(
                      height: 1,
                      color: AppColors.appBackground,
                    ),
                  ),
                );
              },
              errorWidgetBuilder: (context, error) {
                return showPlaceholderError(context: context);
              },
            ),
          ),
          SafeAreaBar(
            children: [
              Divider(
                height: 1,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 6),
                child: AppButton.positive(
                  height: 40,
                  text: "一键处理报价",
                  alignment: Alignment.center,
                  onPressed: () {},
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}

Widget buildNode(BuildContext context, Order item) {
  return QuotationAssistantItem(item: item);
}

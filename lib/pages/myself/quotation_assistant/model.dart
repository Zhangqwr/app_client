import 'package:cs2go_app/api/api.dart';
// import 'package:cs2go_app/pages/order/list/model/all_order_list_model.dart';
// import 'package:cs2go_app/pages/order/list/model/buy_order_list_filter.dart';
// import 'package:cs2go_app/pages/order/list/model/buy_order_list_model.dart';
// import 'package:cs2go_app/pages/order/list/model/sell_order_list_filter.dart';
// import 'package:cs2go_app/pages/order/list/model/sell_order_list_model.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:openapi/openapi.dart';

/// 报价助手
class QuotationAssistantModel extends ViewStateRefreshListModel<Order> {
  @override
  Future<List<Order>> loadData({int pageNum = 1}) async {
    // final responses = await Future.wait<List<Order>>(
    //   [
    //     /// 购买订单-等待收货
    //     AllOrderListModel(filter: BuyOrderFilterWaitingReceive()).loadData(),
    //
    //     /// 购买订单-等待报价
    //     BuyOrderListModel(filter: BuyOrderFilterWaitingSendOffer()).loadData(),
    //
    //     /// 出售订单-等待发货
    //     NeedSendSellOrderListModel(filter: SellOrderFilterWaitingDeliver())
    //         .loadData(),
    //   ],
    //   eagerError: true,
    // );
    // final orders = responses.reduce((value, element) => value + element);
    // return orders;

    final resp = await BaseNetWork.instance.openapi
        .getTradeOfferApi()
        .tradeOfferPending();
    if (resp.data?.code == 0) {
      return resp.data!.data!.toList(growable: false);
    }
    return [];
  }
}

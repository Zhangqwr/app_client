import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/pages/order/list/model/order_list_filter.dart';
import 'package:cs2go_app/pages/order/list/model/order_list_model.dart';
import 'package:cs2go_app/provider/game_select.dart';
import 'package:dio/dio.dart';
import 'package:openapi/openapi.dart';

/// 出售订单记录
class SellOrderListModel extends OrderListModel {
  SellOrderListModel({required OrderListFilter filter}) : super(filter: filter);

  @override
  Future<List<Order>> loadData({int pageNum = 1}) async {
    Response<ApiPageOrder> resp =
        await BaseNetWork.instance.openapi.getOrderApi().sellOrderLog(
              appId: defaultGameSelectStore.currentGame.id,
              status: filter.toServerStatus,
              page: pageNum,
              keyword: keyword,
              size: OrderListModel.defaultPageSize,
            );
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.asList();
    }
    return [];
  }
}

/// 待发货记录
class NeedSendSellOrderListModel extends OrderListModel {
  NeedSendSellOrderListModel({required OrderListFilter filter})
      : super(filter: filter);

  @override
  Future<List<Order>> loadData({int pageNum = 1}) async {
    // TODO：根据状态调用不同接口
    final resp =
        await BaseNetWork.instance.openapi.getOrderApi().allSellOrderLog(
              // status: filter.toServerStatus,
              appId: defaultGameSelectStore.currentGame.id,
              page: pageNum,
              size: OrderListModel.defaultPageSize,
            );
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.asList();
    }
    return [];
  }
}

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/pages/order/list/model/order_list_filter.dart';
import 'package:cs2go_app/pages/order/list/model/order_list_model.dart';
import 'package:cs2go_app/provider/game_select.dart';
import 'package:openapi/openapi.dart';

/// 所有订单记录
class AllOrderListModel extends OrderListModel {
  AllOrderListModel({required OrderListFilter filter}) : super(filter: filter);

  @override
  Future<List<Order>> loadData({int pageNum = 1}) async {
    final resp = await BaseNetWork.instance.openapi.getOrderApi().allOrderLog(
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

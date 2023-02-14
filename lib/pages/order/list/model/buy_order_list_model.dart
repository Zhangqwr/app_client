import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/pages/order/list/model/order_list_model.dart';
import 'package:cs2go_app/provider/game_select.dart';
import 'package:openapi/openapi.dart';

import 'order_list_filter.dart';

/// 购买记录
class BuyOrderListModel extends OrderListModel {
  BuyOrderListModel({required OrderListFilter filter}) : super(filter: filter);

  @override
  Future<List<Order>> loadData({int pageNum = 1}) async {
    final resp = await BaseNetWork.instance.openapi.getOrderApi().buyOrderLog(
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

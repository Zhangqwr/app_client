import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/pages/order/list/model/order_list_model.dart';
import 'package:dio/dio.dart';
import 'package:openapi/openapi.dart';

import 'order_list_filter.dart';

// 两个接口差别细微
class BuyOrderListModel extends OrderListModel {
  BuyOrderListModel({required OrderListFilter filter}) : super(filter: filter);

  @override
  Future<List<Order>> loadData({int pageNum = 1}) async {
    Response<PageOrder> resp = await getOpenapi().getOrderApi().buyOrderLog(
          status: filter.toServerStatus,
          page: pageNum,
        );
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.asList();
    }
    return [];
  }
}

// 两个接口差别细微
class WaitOrderListModel extends OrderListModel {
  WaitOrderListModel({required OrderListFilter filter}) : super(filter: filter);

  @override
  Future<List<Order>> loadData({int pageNum = 1}) async {
    Response<PageOrder> resp = await getOpenapi().getOrderApi().allOrderLog(
          status: filter.toServerStatus,
          page: pageNum,
        );
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.asList();
    }
    return [];
  }
}

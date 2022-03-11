import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/pages/order/list/model/order_list_model.dart';
import 'package:cs2go_app/pages/order/order_status.dart';
import 'package:dio/dio.dart';
import 'package:openapi/openapi.dart';

class SellOrderListModel extends OrderListModel {
  SellOrderListModel({OrderStatus? status}) : super(status: status);
  @override
  Future<List<Order>> loadData({int pageNum = 1}) async {
    Response<PageOrder> resp = await getOpenapi().getOrderApi().sellOrderLog(
          status: status?.toInt,
          page: pageNum,
        );
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.asList();
    }
    return [];
  }
}

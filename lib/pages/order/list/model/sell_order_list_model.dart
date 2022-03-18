import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/pages/order/list/model/order_list_filter.dart';
import 'package:cs2go_app/pages/order/list/model/order_list_model.dart';
import 'package:dio/dio.dart';
import 'package:openapi/openapi.dart';

/// sell order 接口支持状态 wait_for_pay：待付款；wait_for_ship：待收货；success：出售成功；fail：出售失败；不传是全部
class SellOrderListModel extends OrderListModel {
  SellOrderListModel({required OrderListFilter filter}) : super(filter: filter);

  @override
  Future<List<Order>> loadData({int pageNum = 1}) async {
    Response<PageOrder> resp = await getOpenapi().getOrderApi().sellOrderLog(
          status: filter.toServerStatus,
          page: pageNum,
        );
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.asList();
    }
    return [];
  }
}

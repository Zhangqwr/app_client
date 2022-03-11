import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/pages/order/order_status.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:dio/dio.dart';
import 'package:openapi/openapi.dart';

class OrderListModel extends ViewStateRefreshListModel<Order> {
  final OrderStatus? status;

  /// 搜索关键字
  String? keyword;

  OrderListModel({this.status});
  @override
  Future<List<Order>> loadData({int pageNum = 1}) async {
    final api = getOpenapi().getOrderApi();
    Response<PageOrder> resp = await api.sellOrderLog(
        page: pageNum, size: pageSize, status: status?.toInt);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.toList();
    }
    return [];
  }
}

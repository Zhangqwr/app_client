import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/pages/stocks/model/order_deliver_adapter.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:dio/dio.dart';
import 'package:openapi/openapi.dart';

class OrderListModel extends ViewStateRefreshListModel<OrderDeliverAdapter> {
  final int? status;

  /// 搜索关键字
  String? keyword;

  OrderListModel({this.status});
  @override
  Future<List<OrderDeliverAdapter>> loadData({int pageNum = 1}) async {
    final api = getOpenapi().getOrderApi();
    //final int status = 0; // int | null/不传:全部,1待支付,等待,2待发货，待打款,3待收货,4已完成,5发货失败，打款失败,6超时取消
    Response<PageOrder> resp =
        await api.sellOrderLog(page: pageNum, size: pageSize, status: status);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.map((p0) => OrderDeliverAdapter(p0)).toList();
    }
    return [];
  }
}

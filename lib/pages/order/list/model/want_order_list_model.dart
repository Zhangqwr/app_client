import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:dio/dio.dart';
import 'package:openapi/openapi.dart';

class WantOrderListModel extends ViewStateRefreshListModel<Order> {
  final int? status;

  /// 搜索关键字
  String? keyword;

  WantOrderListModel({this.status});
  @override
  Future<List<Order>> loadData({int pageNum = 1}) async {
    Response<PageOrder> resp = await getOpenapi().getOrderApi().buyOrderLog(
          status: 3,
          page: pageNum,
        );
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.asList();
    }
    return [];
  }
}

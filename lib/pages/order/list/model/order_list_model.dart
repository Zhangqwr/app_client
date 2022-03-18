import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:openapi/openapi.dart';

import 'order_list_filter.dart';

class OrderListModel extends ViewStateRefreshListModel<Order> {
  /// 搜索关键字
  String? keyword;

  OrderListFilter filter;

  OrderListModel({required this.filter});

  @override
  Future<List<Order>> loadData({int pageNum = 1}) async {
    return [];
  }
}

import 'package:cs2go_app/provider/game_select.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:openapi/openapi.dart';

import 'order_list_filter.dart';

/// 订单记录。
/// 请使用该类的子类：[BuyOrderListModel] or [SellOrderListModel]
class OrderListModel extends ViewStateRefreshListModel<Order> {
  static int defaultPageSize = 20;

  /// 搜索关键字
  String? keyword;

  OrderListFilter filter;

  void globalCallBack() {
    reloadData();
    notifyListeners();
  }

  OrderListModel({required this.filter}) : super() {
    defaultGameSelectStore.addListener(globalCallBack);
  }

  @override
  dispose() {
    defaultGameSelectStore.removeListener(globalCallBack);
    super.dispose();
  }

  /// 刷新数据
  void reloadData() {
    list.clear();
    refresh();
  }

  @override
  Future<List<Order>> loadData({int pageNum = 1}) async {
    return [];
  }
}

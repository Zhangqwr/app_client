import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/pages/order/list/model/order_list_model.dart';
import 'package:dio/dio.dart';
import 'package:openapi/openapi.dart';

/// buy order 接口支持状态 wait_for_pay：待付款；wait_for_ship：等待报价；wait_for_receive：等待收货；success：出售成功；fail：出售失败；不传是全部
class BuyOrderListModel extends OrderListModel {
  BuyOrderListModel({this.status}) : super();

  final BuyLogStatusEnum? status;

  @override
  Future<List<Order>> loadData({int pageNum = 1}) async {
    Response<PageOrder> resp = await getOpenapi().getOrderApi().buyOrderLog(
          status: status,
          page: pageNum,
        );
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.asList();
    }
    return [];
  }
}

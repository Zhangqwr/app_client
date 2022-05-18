import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:dio/dio.dart';
import 'package:openapi/openapi.dart';

class WithdrawLogModel extends ViewStateRefreshListModel<Withdraw> {
  @override
  Future<List<Withdraw>> loadData({int pageNum = 1}) async {
    final api = BaseNetWork.instance.openapi.getAccountApi();

    Response<PageWithdraw> resp =
        await api.withdrawHistory(page: pageNum, size: pageSize);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.asList();
    }
    return [];
  }
}

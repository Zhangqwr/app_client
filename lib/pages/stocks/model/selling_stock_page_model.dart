import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/pages/stocks/model/selling_inventory.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:dio/dio.dart';
import 'package:openapi/openapi.dart';

class SellingStockPageModel
    extends ViewStateRefreshListModel<SellingInventory> {
  /// 搜索关键字
  String? keyword;

  /// 0:默认 1：最新上架 2:价格升序 3：价格降序 4：磨损升序 5：磨损降序
  int sort = 0;

  @override
  Future<List<SellingInventory>> loadData({int pageNum = 1}) async {
    List<SellingInventory> ret = [];
    final api = getOpenapi().getMarketApi();
    Response<PageMarket> response = await api.myMarket(
        page: pageNum, size: pageSize, keyword: keyword, orderBy: sort);
    if (response.isSuccess && response.data!.code == 0) {
      ret.addAll(response.data!.items.map((p0) => SellingInventory(p0)));
    }
    return ret;
  }
}

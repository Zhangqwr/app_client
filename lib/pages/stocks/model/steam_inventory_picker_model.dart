import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/pages/stocks/model/steam_inventory_wrapper.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:dio/dio.dart';
import 'package:openapi/openapi.dart';

import 'inventory_data.dart';

class SteamInventoryPickerModel
    extends ViewStateRefreshListModel<SteamInventoryWrapper> {
  @override
  int get pageSize => 100;

  /// 0:默认 1：最新上架 2:价格升序 3：价格降序 4：磨损升序 5：磨损降序
  int sort = 0;

  /// 搜索关键字
  String? keyword;
  @override
  Future<List<SteamInventoryWrapper>> loadData({int pageNum = 1}) async {
    List<SteamInventoryWrapper> ret = [];
    final api = getOpenapi().getSteamInventoryApi();
    Response<PageSteamInventory> response = await api.getSteamInventory(
      page: pageNum,
      size: pageSize,
      keyword: keyword,
      refresh: true,
    );
    if (response.isSuccess && response.data!.code == 0) {
      for (final item in response.data!.items) {
        final wrapper = SteamInventoryWrapper(base: item);
        // final Response<PackSteamInventoryExt> resp =
        //     await api.getItemFloat(assetid: item.assetid);
        // if (resp.isSuccess && resp.data!.code == 0) {
        //   SteamInventoryExt ext = resp.data!.data!;
        //   wrapper.ext = ext;
        // }
        ret.add(wrapper);
      }
    }
    return ret;
  }

  Future<InventoryData> fetchInventoryData() async {
    final value =
        await getOpenapi().getSteamInventoryApi().getSteamInventoryValue();
    if (value.isSuccess && value.data!.code == 0) {
      final counts =
          await getOpenapi().getSteamInventoryApi().getSteamInventory(
                page: 1,
                size: 1,
              );
      if (counts.isSuccess && counts.data!.code == 0) {
        return InventoryData(
            total: counts.data!.total, value: value.data!.data!.toDouble());
      }
      return InventoryData(total: 0, value: 0);
    }
    return InventoryData(total: 0, value: 0);
  }
}

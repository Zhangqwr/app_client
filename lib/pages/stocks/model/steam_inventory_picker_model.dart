import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/pages/stocks/model/steam_inventory_wrapper.dart';
import 'package:cs2go_app/pages/stocks/widgets/count_value.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:dio/dio.dart';
import 'package:openapi/openapi.dart';

typedef SteamInventoryPickerModelChanged = Function(
    PageSteamInventory inventory);

class SteamInventoryPickerModel
    extends ViewStateRefreshListModel<SteamInventoryWrapper> {
  /// 可以按名称过滤
  final String? filterName;

  /// 请求回调，用于外部使用数据
  final SteamInventoryPickerModelChanged? onLoadData;

  SteamInventoryPickerModel({this.onLoadData, this.filterName});

  /// 0:默认 1：最新上架 2:价格升序 3：价格降序 4：磨损升序 5：磨损降序
  int sort = 0;

  /// 搜索关键字
  String? keyword;

  /// 是否在搜索模式
  bool get searching => keyword != null;

  /// 库存总量
  int? _total;
  int get total => _total ?? 0;

  @override
  Future<List<SteamInventoryWrapper>> loadData({int pageNum = 1}) async {
    List<SteamInventoryWrapper> ret = [];
    final api = BaseNetWork.instance.openapi.getSteamInventoryApi();
    Response<PageSteamInventory> response = await api.getSteamInventory(
      page: pageNum,
      size: pageSize,
      keyword: keyword,
      marketHashName: filterName,
    );
    if (response.isSuccess && response.data!.code == 0) {
      if (onLoadData != null) {
        onLoadData!(response.data!);
      }
      _total = response.data!.total;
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

  Future<CountValueData> fetchInventoryData() async {
    final value = await BaseNetWork.instance.openapi
        .getSteamInventoryApi()
        .getSteamInventoryValue();
    if (value.isSuccess && value.data!.code == 0) {
      final counts = await BaseNetWork.instance.openapi
          .getSteamInventoryApi()
          .getSteamInventory(
            page: 1,
            size: 1,
          );
      if (counts.isSuccess && counts.data!.code == 0) {
        return CountValueData(
            count: counts.data!.total, value: value.data!.data!.toDouble());
      }
      return CountValueData(count: 0, value: 0);
    }
    return CountValueData(count: 0, value: 0);
  }
}

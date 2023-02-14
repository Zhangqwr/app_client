import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/pages/market/model/filter_request_parameters.dart';
import 'package:cs2go_app/pages/stocks/model/steam_inventory_wrapper.dart';
import 'package:cs2go_app/pages/stocks/widgets/count_value.dart';
import 'package:cs2go_app/provider/game_select.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:openapi/openapi.dart';

typedef SteamInventoryPickerModelChanged = Function(
    ApiPageSteamInventory inventory);

class SteamInventoryPickerModel
    extends ViewStateRefreshListModel<SteamInventoryWrapper> {
  /// 可以按名称过滤
  final String? filterName;

  /// 让每个item显示的固定价格
  final num? fixedItemPrice;

  /// 每次通过接口请求回调，用于外部使用数据
  SteamInventoryPickerModelChanged? afterLoadData;

  SteamInventoryPickerModel({
    this.filterName,
    this.fixedItemPrice,
  });

  /// 过滤参数Model
  final FilterRequestParameter _filterParameter = FilterRequestParameter();

  FilterRequestParameter get filterParameter => _filterParameter;

  // 属于通用筛选器请求时需要上报搜索结果
  bool? needReportBelongToCommonFilter;

  // 设置排序参数，然后进行刷新
  void setFilterParameterWithOrderBy(int orderBy) {
    _filterParameter.orderBy = orderBy;
    refresh();
    notifyListeners();
  }

  /// 设置过滤参数，重新请求数据（用于选择筛选项）
  /// unRefresh 需要刷新_不传值、不需要刷新_传true
  void setFilterParameterWithMap(
      {Map<String, dynamic>? filterParameterMap, bool? unRefresh}) {
    if (filterParameterMap == null) {
      return;
    }
    _filterParameter.applyFilterParameter(filterParameterMap);
    if (unRefresh == true) {
      // 设置参数：不刷新
      return;
    }
    needReportBelongToCommonFilter = true;
    refresh();
    notifyListeners();
  }

  /// 是否在搜索模式
  bool get searching => _filterParameter.keyword != null;

  /// 库存总量
  int? _total;

  int get total => _total ?? 0;

  @override
  Future<List<SteamInventoryWrapper>> loadData({int pageNum = 1}) async {
    List<SteamInventoryWrapper> ret = [];
    final api = BaseNetWork.instance.openapi.getSteamInventoryApi();
    final response = await api.getSteamInventory(
        appId: defaultGameSelectStore.currentGame.id,
        marketHashName: filterName,
        page: pageNum,
        size: pageSize,
        orderBy: _filterParameter.orderBy,
        keyword: _filterParameter.keyword,
        minPrice: _filterParameter.minPrice,
        maxPrice: _filterParameter.maxPrice,
        minExteriorValue: _filterParameter.minExterior,
        maxExteriorValue: _filterParameter.maxExterior,
        minFadePhase: _filterParameter.minFadePhase,
        maxFadePhase: _filterParameter.maxFadePhase,
        paintSeed: _filterParameter.paintSeed,
        isSticker: _filterParameter.stickers,
        isPatch: _filterParameter.clothChapter,
        isNameable: _filterParameter.rename,
        type: _filterParameter.type,
        hero: _filterParameter.hero,
        slot: _filterParameter.slot,
        rarity: _filterParameter.rarity,
        exterior: _filterParameter.exterior,
        quality: _filterParameter.quality,
        itemset: _filterParameter.itemSet,
        phase: _filterParameter.phase);
    if (response.data!.code == 0) {
      if (afterLoadData != null) {
        afterLoadData!(response.data!);
      }
      _total = response.data!.total;
      for (final item in response.data!.items) {
        final wrapper = SteamInventoryWrapper(
          base: item,
          fixedPrice: fixedItemPrice,
        );
        // final Response<PackSteamInventoryExt> resp =
        //     await api.getItemFloat(assetid: item.assetid);
        // if (resp.isSuccess && resp.data!.code == 0) {
        //   SteamInventoryExt ext = resp.data!.data!;
        //   wrapper.ext = ext;
        // }
        ret.add(wrapper);
      }
    }
    if (needReportBelongToCommonFilter == true) {
      // 筛选器参数更新，打点需要同步更新
      EventTrackerCommonFilter.clickFilterPanelConfirm(
          fromPage: PageNameEnum.myInventory,
          hasData: ret.isNotEmpty,
          filterParamsModel: _filterParameter);
    }
    needReportBelongToCommonFilter = false;
    return ret;
  }

  Future<CountValueData> fetchInventoryData() async {
    final value = await BaseNetWork.instance.openapi
        .getSteamInventoryApi()
        .getSteamInventoryValue(
          appId: defaultGameSelectStore.currentGame.id,
        );
    if (value.data!.code == 0) {
      final counts = await BaseNetWork.instance.openapi
          .getSteamInventoryApi()
          .getSteamInventory(
            appId: defaultGameSelectStore.currentGame.id,
            page: 1,
            size: 1,
          );
      if (counts.data!.code == 0) {
        return CountValueData(
            count: counts.data!.total, value: value.data!.data!.toDouble());
      }
      return CountValueData(count: 0, value: 0);
    }
    return CountValueData(count: 0, value: 0);
  }
}

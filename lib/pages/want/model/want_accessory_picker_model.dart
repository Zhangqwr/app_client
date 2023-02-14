import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/pages/market/model/filter_request_parameters.dart';
import 'package:cs2go_app/pages/want/model/want_accessory_picker_item_model.dart';
import 'package:cs2go_app/provider/game_select.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';

class WantAccessoryPickerModel
    extends ViewStateRefreshListModel<WantAccessoryPickerItemModel> {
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

  // 设置关键字参数，然后进行刷新
  void setFilterParameterWithKeyWord(String? keyWord) {
    _filterParameter.keyword = keyWord == "" ? null : keyWord;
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

  @override
  Future<List<WantAccessoryPickerItemModel>> loadData({int pageNum = 1}) async {
    List<WantAccessoryPickerItemModel> ret = [];
    final api = BaseNetWork.instance.openapi.getSteamInventoryApi();
    final response = await api.steamAllItem(
        appId: defaultGameSelectStore.currentGame.id,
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
        // paintSeed: _filterParameter.paintSeed,
        // isSticker: _filterParameter.stickers,
        // isPatch: _filterParameter.clothChapter,
        // isNameable: _filterParameter.rename,
        type: _filterParameter.type,
        hero: _filterParameter.hero,
        slot: _filterParameter.slot,
        rarity: _filterParameter.rarity,
        exterior: _filterParameter.exterior,
        quality: _filterParameter.quality,
        itemset: _filterParameter.itemSet,
        phase: _filterParameter.phase);
    if (response.data!.code == 0) {
      ret.addAll(response.data!.items
          .map((p0) => WantAccessoryPickerItemModel(p0))
          .toList(growable: false));
    }

    if (needReportBelongToCommonFilter == true) {
      // 筛选器参数更新，打点需要同步更新
      EventTrackerCommonFilter.clickFilterPanelConfirm(
          fromPage: PageNameEnum.wantLaunchTabPage,
          hasData: ret.isNotEmpty,
          filterParamsModel: _filterParameter);
    }
    needReportBelongToCommonFilter = false;
    return ret;
  }
}

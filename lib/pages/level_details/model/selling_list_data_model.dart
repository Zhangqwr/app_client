import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/pages/level_details/model/selling_item_model.dart';
import 'package:cs2go_app/pages/market/model/filter_request_parameters.dart';
import 'package:cs2go_app/provider/game_select.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';

class SellListModel extends ViewStateRefreshListModel<SellingItemModel> {
  String? marketHashName;

  // 活动代码（可以适用于所有活动）
  String? activityCode;

  @override
  bool get loadMoreNeedLogin => true;

  /// 过滤参数Model
  FilterRequestParameter _filterParameter = FilterRequestParameter();

  FilterRequestParameter get filterParameter => _filterParameter;

  // 属于通用筛选器请求时需要上报搜索结果
  bool? needReportBelongToCommonFilter;

  // 重置筛选条件
  void resetRequestParameter() {
    _filterParameter = FilterRequestParameter();
  }

  // 设置排序参数，然后进行刷新
  void setFilterParameterWithOrderBy(int orderBy) {
    _filterParameter.orderBy = orderBy;
    reloadData();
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

    reloadData();
  }

  void reloadData() {
    list.clear();
    refresh();
    notifyListeners();
  }

  @override
  int get pageSize => 10;

  @override
  Future<List<SellingItemModel>> loadData({int pageNum = 1}) async {
    List<SellingItemModel> ret = [];

    final api = BaseNetWork.instance.openapi.getMarketNodeApi();

    final resp = await api.filterMarketV2(
        appId: defaultGameSelectStore.currentGame.id,
        marketHashName: marketHashName,
        activityCode: activityCode,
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
    if (resp.data!.code == 0) {
      final realResult =
          resp.data!.items.map((element) => SellingItemModel(element));
      ret.addAll(realResult);
      // 加载第一页时，上报是否加载到在售列表页数据
      if (pageNum == 1) {
        EventTrackerSelling.mallSellingLoadData(
            marketHashName, realResult.isNotEmpty);
      }
    }
    if (needReportBelongToCommonFilter == true) {
      // 筛选器参数更新，打点需要同步更新
      EventTrackerCommonFilter.clickFilterPanelConfirm(
          fromPage: PageNameEnum.spuDetail,
          hasData: ret.isNotEmpty,
          filterParamsModel: _filterParameter);
    }
    needReportBelongToCommonFilter = false;
    return ret;
  }
}

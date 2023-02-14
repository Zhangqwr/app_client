import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/pages/market/model/filter_request_parameters.dart';
import 'package:cs2go_app/pages/market/model/market_list_item_model.dart';
import 'package:cs2go_app/pages/section/widgets/ornaments_single_card.dart';
import 'package:cs2go_app/provider/game_select.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class TrendRankDataListModel
    extends ViewStateRefreshListModel<MarketListItemModel> {
  @override
  bool get loadMoreNeedLogin => true;

  final PageNameEnum pageName;

  /// 过滤参数Model
  final FilterRequestParameter _filterParameter = FilterRequestParameter();

  FilterRequestParameter get filterParameter => _filterParameter;

  // 关联的有通用筛选器
  bool? belongToCommonFilter;

  // 属于搜索页面时需要上报搜索结果
  bool? needReportBelongToSearchPage;

  // 属于通用筛选器请求时需要上报搜索结果
  bool? needReportBelongToCommonFilter;

  TrendRankDataListModel({required this.pageName});

  // 设置排序参数，然后进行刷新
  void setFilterParameterWithOrderBy(int orderBy) {
    _filterParameter.orderBy = orderBy;
    reloadData();
    notifyListeners();
  }

  // 设置关键字参数，然后进行刷新
  void setFilterParameterWithKeyWord(String? keyWord) {
    _filterParameter.keyword = keyWord == "" ? null : keyWord;
    // 属于搜索页面，关键字有效时才上报
    if (pageName == PageNameEnum.searchIndex &&
        _filterParameter.keyword != null &&
        _filterParameter.keyword!.isNotEmpty) {
      needReportBelongToSearchPage = true;
    } else {
      needReportBelongToSearchPage = false;
    }
    reloadData();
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

    if (belongToCommonFilter == true) {
      needReportBelongToCommonFilter = true;
    } else {
      needReportBelongToCommonFilter = false;
    }

    reloadData();
    notifyListeners();
  }

  /// 刷新数据
  void reloadData() {
    list.clear();
    refresh();
  }

  /// 自定义请求方法
  @override
  Future<List<MarketListItemModel>> loadData({int pageNum = 1}) async {
    List<MarketListItemModel> ret = [];
    final api = BaseNetWork.instance.openapi.getMarketApi();
    // 筛选器参数更新，打点需要同步更新
    final resp = await api.sectionTrendRank(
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
        paintSeed: _filterParameter.paintSeed,
        isSticker: _filterParameter.stickers,
        isPatch: _filterParameter.clothChapter,
        isNameable: _filterParameter.rename,
        type: _filterParameter.type,
        rarity: _filterParameter.rarity,
        exterior: _filterParameter.exterior,
        quality: _filterParameter.quality,
        itemset: _filterParameter.itemSet,
        phase: _filterParameter.phase);

    if (resp.statusCode == 200 && resp.data!.code == 0) {
      final result = resp.data!.items.asList();
      List<MarketListItemModel> realResult =
          result.map((e) => MarketListItemModel(e)).toList();
      ret.addAll(realResult);
    }

    if (needReportBelongToSearchPage == true) {
      EventTrackerCommon.getSearchResult(
          _filterParameter.keyword ?? '', ret.isNotEmpty);
    } else if (needReportBelongToCommonFilter == true) {
      // 筛选器参数更新，打点需要同步更新
      EventTrackerCommonFilter.clickFilterPanelConfirm(
          fromPage: pageName,
          hasData: ret.isNotEmpty,
          filterParamsModel: _filterParameter);
    }
    needReportBelongToSearchPage = false;
    needReportBelongToCommonFilter = false;
    return ret;
  }
}

/// Steam分类物品筛选结果列表
class TrendRankFilterListView extends StatefulWidget {
  final TrendRankDataListModel model;
  final Color? backgroundColor;
  final double? paddingTap;
  final int? menuKey;

  const TrendRankFilterListView(
      {Key? key,
      required this.model,
      this.menuKey,
      this.backgroundColor = AppColors.mainBackground,
      this.paddingTap})
      : super(key: key);

  @override
  State<StatefulWidget> createState() => _TrendRankFilterListViewState();
}

class _TrendRankFilterListViewState extends State<TrendRankFilterListView> {
  /// 是否具有下拉加载功能
  final bool enablePullUp = true;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ProviderWidget<TrendRankDataListModel>(
      builder: buildContentList,
      model: widget.model,
      onModelReady: (model) => model.initData(),
      autoDispose: true,
      child: buildContentList(context, widget.model, null),
    );
  }

  /// 创建内容列表
  Widget buildContentList(
      BuildContext context, TrendRankDataListModel model, Widget? child) {
    return Container(
      color: widget.backgroundColor,
      child: CustomRefreshListWidget(
        productRealWidget: () {
          return AlignedGridView.count(
            padding: EdgeInsets.fromLTRB(
                Dimens.screenPadding,
                widget.paddingTap ?? 0,
                Dimens.screenPadding,
                Dimens.screenPadding),
            crossAxisCount: 1,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            itemCount: model.list.length,
            itemBuilder: (context, index) {
              MarketListItemModel item = model.list[index];
              return buildMarket(context, item);
            },
          );
        },
        itemCount: model.list.length,
        stateModel: model,
        controller: model.refreshController,
        onRefresh: model.refresh,
        onLoading: model.loadMore,
        showNeedLoginFooter: model.showNeedLoginFooter,
      ),
    );
  }

  /// 创建单个物品卡片
  Widget buildMarket(BuildContext context, MarketListItemModel item) {
    return OrnamentsSingleCard(
      item: item,
      flag: widget.model._filterParameter.orderBy!,
      onTap: () {
        EventTrackerSection.clickSectionListItem(
            context, widget.menuKey, item.base.marketHashName.toString());
        NavigatorUtils.push(
          context,
          AccessoryCategoryDetailPageRoute(
            marketHashName: item.base.marketHashName.toString(),
          ),
        );
      },
    );
  }
}

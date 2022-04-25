import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/market/model/filter_request_parameters.dart';
import 'package:cs2go_app/pages/market/widgets/common_filter_mixin.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_stock.dart';
import 'package:cs2go_app/pages/want/want_recv_model.dart';
import 'package:cs2go_app/provider/market_filter_model.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:openapi/openapi.dart';

class WantRecvData extends ViewStateRefreshListModel<WantRecvModel> {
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
  Future<List<WantRecvModel>> loadData({int pageNum = 1}) async {
    List<WantRecvModel> ret = [];
    final api = BaseNetWork.instance.openapi.getSteamInventoryApi();
    Response<PageSteamItem> response = await api.steamAllItem(
      page: pageNum,
      size: pageSize,
      orderBy: _filterParameter.orderBy,
      keyword: _filterParameter.keyword,
      minPrice: _filterParameter.minPrice,
      maxPrice: _filterParameter.maxPrice,
      minExteriorValue: _filterParameter.minExterior,
      maxExteriorValue: _filterParameter.maxExterior,
      // paintSeed: _filterParameter.paintSeed,
      // isSticker: _filterParameter.stickers,
      // isPatch: _filterParameter.clothChapter,
      // isNameable: _filterParameter.rename,
      type: _filterParameter.type,
      rarity: _filterParameter.rarity,
      exterior: _filterParameter.exterior,
      quality: _filterParameter.quality,
      itemset: _filterParameter.itemSet,
    );
    if (response.data!.code == 0) {
      ret.addAll(response.data!.items
          .map((p0) => WantRecvModel(p0))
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

/// 发起求购页面
class WantRecvPage extends StatefulWidget {
  const WantRecvPage({Key? key}) : super(key: key);

  @override
  _WantRecvPageState createState() => _WantRecvPageState();
}

class _WantRecvPageState extends State<WantRecvPage>
    with SingleTickerProviderStateMixin, CommonFilterMixin {
  // 负责筛选器数据
  late MarketFilterModel _filterModel;

  /// 搜索控制器
  final TextEditingController _searchController = TextEditingController();

  WantRecvData model = WantRecvData();

  @override
  void initState() {
    super.initState();

    EventTrackerWant.enterWantLaunchPage();

    // 初始化筛选项信息
    initFilterData();
  }

  @override
  void dispose() {
    super.dispose();
  }

  // 初始化筛选项信息
  void initFilterData() {
    _filterModel = MarketFilterModel(context);
    _filterModel.initData();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// 搜索入口
        Container(
          color: AppColors.colorFFF,
          child: Row(
            children: [
              Expanded(
                child: SearchWidget(
                  insets: const EdgeInsets.only(
                    left: Dimens.gap14,
                    right: 0,
                    bottom: 7,
                    top: 7,
                  ),
                  controller: _searchController,
                  onEditingClick: (value) {
                    NavigatorUtils.push<String>(context,
                            SearchIndexPageRoute(getKeyWorkResult: true))
                        .then((value) {
                      if (value == null) {
                        return;
                      }
                      _searchController.text = value;
                      model.setFilterParameterWithKeyWord(
                          _searchController.text);
                    });
                  },
                  onValueChangedCallBack: (value) {
                    if (model.filterParameter.keyword != value) {
                      _searchController.text = value;
                      model.setFilterParameterWithKeyWord(value);
                    }
                  },
                ),
              ),
              IconButton(
                onPressed: () {
                  showMarketFilterView(filterModel: _filterModel);
                },
                icon: IconFont(
                  IconNames.icon_screen,
                  size: 12,
                  color: '#666666',
                ),
              )
            ],
          ),
        ),
        Container(
          color: AppColors.colorFFF,
          child: showFilterResult(filterModel: _filterModel),
        ),
        Expanded(
          child: Scaffold(
            body: ProviderWidget<WantRecvData>(
              builder: buildBody,
              model: model,
              onModelReady: (model) => model.initData(),
              autoDispose: true,
              child: buildBody(context, model, null),
            ),
          ),
        )
      ],
    );
  }

  Widget buildBody(BuildContext context, WantRecvData model, Widget? child) {
    return CustomRefreshListWidget(
      productRealWidget: () {
        return Container(
          margin: const EdgeInsets.all(Dimens.screenPadding),
          child: AlignedGridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: model.list.length,
            // 一行的个数
            crossAxisCount: 2,
            // 物品之间的距离
            crossAxisSpacing: 10,
            // 物品底部的距离
            mainAxisSpacing: 10,
            itemBuilder: (context, index) {
              WantRecvModel item = model.list[index];
              return buildNode(context, item);
            },
          ),
        );
      },
      itemCount: model.list.length,
      stateModel: model,
      controller: model.refreshController,
      onRefresh: model.refresh,
      onLoading: model.loadMore,
    );
  }

  @override
  void reloadDataWithFilterChanged() {
    final filterParameters = _filterModel.getLastedRequestParameters();
    model.setFilterParameterWithMap(filterParameterMap: filterParameters);
  }

  @override
  PageNameEnum currentPageName() {
    return PageNameEnum.wantLaunchTabPage;
  }
}

Widget buildNode(BuildContext context, WantRecvModel item) {
  return GestureDetector(
    child: Stack(
      children: [
        SteamStock(
          data: item,
          enableStatusTag: false,
        ),
      ],
    ),
    onTap: () async {
      /// 条件检查
      final checker = RequirementChecker.only(items: [
        RequirementItem.account,
        RequirementItem.steamTradeLink,
      ]);
      final processor = await checker.check();
      if (processor != null) {
        processor.process(context);
        return;
      }
      NavigatorUtils.push(
        context,
        WantCreationPageRoute(marketHashName: item.base.marketHashName),
      );
    },
  );
}

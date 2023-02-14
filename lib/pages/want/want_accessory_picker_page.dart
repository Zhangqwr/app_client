import 'package:cs2go_app/constants/business_type.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/mixins/game_select_state_mixin.dart';
import 'package:cs2go_app/pages/market/widgets/common_filter_mixin.dart';
import 'package:cs2go_app/pages/market/widgets/entrance_common_filter.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_stock.dart';
import 'package:cs2go_app/pages/want/model/want_accessory_picker_item_model.dart';
import 'package:cs2go_app/pages/want/model/want_accessory_picker_model.dart';
import 'package:cs2go_app/provider/market_filter_model.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

/// 发起求购页面
class WantAccessoryPickerPage extends StatefulWidget {
  const WantAccessoryPickerPage({Key? key}) : super(key: key);

  @override
  _WantAccessoryPickerPageState createState() =>
      _WantAccessoryPickerPageState();
}

class _WantAccessoryPickerPageState extends State<WantAccessoryPickerPage>
    with
        SingleTickerProviderStateMixin,
        CommonFilterMixin,
        GameSelectStateMixin {
  // 负责筛选器数据
  late MarketFilterModel _filterModel;

  /// 搜索控制器
  final TextEditingController _searchController = TextEditingController();

  WantAccessoryPickerModel model = WantAccessoryPickerModel();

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
  reloadDataByGameSelected() {
    initFilterData();
    _searchController.text = "";
    model.filterParameter.keyword = "";
    setState(() {});
    model.refreshController.requestRefresh();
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
                    bottom: 5,
                    top: 5,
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
              EntranceCommonFilter(
                onTap: () {
                  showMarketFilterView(filterModel: _filterModel);
                },
                leftSize: 16,
                rightSize: Dimens.screenPadding,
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
            body: ProviderWidget<WantAccessoryPickerModel>(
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

  Widget buildBody(
      BuildContext context, WantAccessoryPickerModel model, Widget? child) {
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
              WantAccessoryPickerItemModel item = model.list[index];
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
    _filterModel.getLastedRequestParameters().then((filterParameters) {
      model.setFilterParameterWithMap(filterParameterMap: filterParameters);
    });
  }

  @override
  PageNameEnum currentPageName() {
    return PageNameEnum.wantLaunchTabPage;
  }
}

Widget buildNode(BuildContext context, WantAccessoryPickerItemModel item) {
  return GestureDetector(
    child: Stack(
      children: [
        SteamStock(
          data: item,
          enableStatusTag: false,
          usable: !item.selling && !item.locking && !item.unavailable,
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
        processor.process(context, BusinessTypeEnum.want);
        return;
      }
      NavigatorUtils.push(
        context,
        WantCreationPageRoute(marketHashName: item.base.marketHashName),
      );
    },
  );
}

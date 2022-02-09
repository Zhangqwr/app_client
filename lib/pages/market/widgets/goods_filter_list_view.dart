import 'dart:math';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/pages/market/model/filter_request_parameters.dart';
import 'package:cs2go_app/pages/market/model/market_list_item_model.dart';
import 'package:cs2go_app/pages/market/widgets/ornaments_card.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:openapi/openapi.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class MarketHomeDataListModel
    extends ViewStateRefreshListModel<MarketListItemModel> {
  /// 过滤参数Model
  FilterRequestParameter _filterParameter = FilterRequestParameter();

  FilterRequestParameter get filterParameter => _filterParameter;

  // 设置排序参数，然后进行刷新
  void setFilterParameterWithOrderBy(int orderBy) {
    _filterParameter.orderBy = orderBy;
    reloadData();
    notifyListeners();
  }

  // 设置关键字参数，然后进行刷新
  void setFilterParameterWithKeyWord(String? keyWord) {
    _filterParameter.keyword = keyWord == "" ? null : keyWord;
    reloadData();
    notifyListeners();
  }

  /// 设置过滤参数，重新请求数据（用于选择筛选项）
  /// unRefresh 需要刷新_不传值、不需要刷新_传true
  void setFilterParameterWithMap({Map? filterParameterMap, bool? unRefresh}) {
    if (filterParameterMap == null) {
      return;
    }
    _filterParameter.applyFilterParameter(filterParameterMap);
    if (unRefresh == true) {  // 设置参数：不刷新
      return;
    }
    reloadData();
    notifyListeners();
  }

  /// 刷新数据
  void reloadData() {
    refresh();
  }

  /// 自定义请求方法
  @override
  Future<List<MarketListItemModel>> loadData({int pageNum = 1}) async {
    final api = getOpenapi().getMarketApi();
    Response<PageMarket> resp = await api.filterMarket(
        page: pageNum,
        size: 20,
        orderBy: _filterParameter.orderBy,
        minPrice: _filterParameter.minPrice,
        maxPrice: _filterParameter.maxPrice,
        type: _filterParameter.type,
        weapon: _filterParameter.weapon,
        quality: _filterParameter.quality,
        exterior: _filterParameter.exterior,
        rarity: _filterParameter.rarity,
        color: _filterParameter.color,
        keyword: _filterParameter.keyword,
        itemSet: _filterParameter.itemSet);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      print(Random().nextInt(10));
      final result = resp.data!.items.asList();
      List<MarketListItemModel> realResult =
          result.map((e) => MarketListItemModel(e)).toList();

      List<MarketListItemModel> filterResult = [];

      // print("筛选一下，模拟更换数据");
      // if (result.length > 2) {
      //   final first = Random().nextInt(result.length - 1);
      //   final second = Random().nextInt(result.length - 1);
      //   print("本次选中：${first},${second}");
      //   filterResult.add(realResult[first]);
      //   if (first != second) {
      //     filterResult.add(realResult[second]);
      //   }
      // } else {
      //   filterResult.addAll(realResult);
      // }

      filterResult.addAll(realResult);

      return filterResult;
    }
    return [];
  }
}

/// 物品筛选结果列表
class GoodsFilterListView extends StatefulWidget {
  final MarketHomeDataListModel model;

  GoodsFilterListView({Key? key, required this.model}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _GoodsFilterListViewState();
}

class _GoodsFilterListViewState extends State<GoodsFilterListView> {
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
    return ProviderWidget<MarketHomeDataListModel>(
      builder: buildContentList,
      model: widget.model,
      onModelReady: (model) => model.initData(),
      autoDispose: true,
      child: buildContentList(context, widget.model, null),
    );
  }

  /// 创建内容列表
  Widget buildContentList(
      BuildContext context, MarketHomeDataListModel model, Widget? child) {
    return CustomRefreshListWidget(
      productRealWidget: () {
        return AlignedGridView.count(
          padding: EdgeInsets.all(16),
          crossAxisCount: 2,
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
    );
  }

  /// 创建单个物品卡片
  Widget buildMarket(BuildContext context, MarketListItemModel item) {
    return OrnamentsCard(
      item: item,
      onTap: () {
        print("点击列表Card");
      },
    );
    return Container(
      margin: EdgeInsets.only(top: 10),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Color.fromRGBO(Random().nextInt(256), Random().nextInt(256),
            Random().nextInt(256), 1),
      ),
      child: Text(
        '${item.base.name}',
        softWrap: false,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            height: 1.1,
            fontWeight: FontWeight.bold),
      ),
    );
  }
}

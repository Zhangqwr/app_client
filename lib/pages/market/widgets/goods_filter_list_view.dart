import 'dart:math';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/pages/market/model/filter_request_parameters.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:openapi/openapi.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class MarketHomeDataListModel extends ViewStateRefreshListModel<Market> {
  /// 过滤参数Model
  FilterRequestParameter _filterParameter = FilterRequestParameter();

  FilterRequestParameter get filterParameter => _filterParameter;

  /// 设置过滤参数，重新请求数据(用于排序、搜索)
  void setFilterParameter(FilterRequestParameter filterParameter) {
    _filterParameter = filterParameter;
    reloadData();
    notifyListeners();
  }

  /// 设置过滤参数，重新请求数据（用于选择筛选项）
  void setFilterParameterWithMap({Map? filterParameterMap}) {
    if (filterParameterMap == null) {
      return;
    }
    _filterParameter.applyFilterParameter(filterParameterMap);
    reloadData();
    notifyListeners();
  }

  /// 刷新数据
  void reloadData() {
    refresh();
  }

  /// 自定义请求方法
  @override
  Future<List<Market>> loadData({int pageNum = 1}) async {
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

      print("筛选一下，模拟更换数据");
      List<Market> filterResult = [];
      if (result.length > 2) {
        final first = Random().nextInt(result.length - 1);
        final second = Random().nextInt(result.length - 1);
        print("本次选中：${first},${second}");
        filterResult.add(result[first]);
        if (first != second) {
          filterResult.add(result[second]);
        }
      } else {
        filterResult.addAll(result);
      }

      return filterResult;
    }
    return [];

    // final int orderBy = 56; // int | null/0:默认 1：价格升序 2:价格降序 3：折扣最大 4：折扣最小
    // final int minPrice = 56; // int |
    // final int maxPrice = 56; // int |
    // final String type = ''; // String | 手枪、匕首、步枪等
    // final String weapon = ''; // String | 刺刀、蝴蝶刀、沙漠之鹰、运动手套等
    // final String quality = ''; // String | 普通、纪念品、StatTrak™等
    // final String exterior = ''; // String | 崭新出厂，略有磨损等（多选用,隔开）
    // final String rarity = ''; // String | 违禁、隐秘、保密、受限等（多选用,隔开）
    // final String color = ''; // String | 红、蓝、绿等
    // final String keyword = ''; // String |
    // final String itemSet = ''; // String | 激流大行动、蛇噬、狂牙大行动等
    // final int page = 56; // int |
    // final int size = 56; // int |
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
    if (model.isBusy) {
      return Container(
        child: Text('正在刷新'),
      );
    }
    return SmartRefresher(
      controller: model.refreshController,
      header: WaterDropHeader(),
      footer: RefresherFooter(),
      onRefresh: model.refresh,
      onLoading: model.loadMore,
      enablePullUp: enablePullUp,
      child: AlignedGridView.count(
        crossAxisCount: 2,
        mainAxisSpacing: 4,
        crossAxisSpacing: 4,
        itemCount: model.list.length,
        itemBuilder: (context, index) {
          Market item = model.list[index];
          return buildMarket(context, item);
        },
      ),
    );
  }

  /// 创建单个物品卡片
  Widget buildMarket(BuildContext context, Market item) {
    return Container(
      margin: EdgeInsets.only(top: 10),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Color.fromRGBO(Random().nextInt(256), Random().nextInt(256),
            Random().nextInt(256), 1),
      ),
      child: Text(
        '${item.name}',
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

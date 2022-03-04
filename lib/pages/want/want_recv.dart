import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/pages/market/model/market_list_item_model.dart';
import 'package:cs2go_app/pages/market/widgets/ornaments_card.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:openapi/openapi.dart';

class WantRecvModel extends ViewStateRefreshListModel<MarketListItemModel> {
  @override
  Future<List<MarketListItemModel>> loadData({int pageNum = 1}) async {
    final api = getOpenapi().getMarketApi();
    try {
      Response<PageMarket> resp = await api.filterMarket(
        page: pageNum,
        size: pageSize,
      );
      if (resp.statusCode == 200 && resp.data!.code == 0) {
        final result = resp.data!.items.asList();
        List<MarketListItemModel> realResult =
            result.map((e) => MarketListItemModel(e)).toList();
        return realResult;
      }
    } catch (e) {}
    return [];
  }
}

class WantRecvPage extends StatefulWidget {
  WantRecvPage({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _WantRecvPageState createState() => _WantRecvPageState();
}

class _WantRecvPageState extends State<WantRecvPage>
    with SingleTickerProviderStateMixin {
  /// 搜索控制器
  TextEditingController _searchController = TextEditingController();

  WantRecvModel model = WantRecvModel();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// 搜索入口
        SearchWidget(
          controller: _searchController,
          onEditingClick: (value) {
            NavigatorUtils.push<String>(
                    context, SearchIndexPageRoute(getKeyWorkResult: true))
                .then(_onKeywordChanged);
          },
          onValueChangedCallBack: (value) {
            _onKeywordChanged(value);
          },
        ),
        Expanded(
          child: Scaffold(
            body: ProviderWidget<WantRecvModel>(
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

  Widget buildBody(BuildContext context, WantRecvModel model, Widget? child) {
    return CustomRefreshListWidget(
      productRealWidget: () {
        return Container(
          margin: EdgeInsets.all(15),
          child: AlignedGridView.count(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: model.list.length,
            // 一行的个数
            crossAxisCount: 2,
            // 物品之间的距离
            crossAxisSpacing: 10,
            // 物品底部的距离
            mainAxisSpacing: 10,
            itemBuilder: (context, index) {
              MarketListItemModel item = model.list[index];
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

  /// 搜索关键词变化
  _onKeywordChanged(String? keyword) {
    if (keyword == null) {
      return;
    }
    print(keyword);
    _searchController.text = keyword;
  }
}

Widget buildNode(BuildContext context, MarketListItemModel item) {
  return OrnamentsCard(
    item: item,
    onTap: () {
      NavigatorUtils.pushNamed(context, RouteName.orderby);
      NavigatorUtils.push(
        context,
        OrderbyRoute(itemId: item.base.itemId),
      );
    },
  );
}

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/pages/stocks/model/order_deliver_adapter.dart';
import 'package:cs2go_app/pages/stocks/widgets/deliver_item.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

class WaitForSendingModel
    extends ViewStateRefreshListModel<OrderDeliverAdapter> {
  /// 搜索关键字
  String? keyword;
  @override
  Future<List<OrderDeliverAdapter>> loadData({int pageNum = 1}) async {
    final api = getOpenapi().getOrderApi();
    //final int status = 0; // int | null/不传:全部,1待支付,等待,2待发货，待打款,3待收货,4已完成,5发货失败，打款失败,6超时取消
    Response<PageOrder> resp =
        await api.buyOrderLog(page: pageNum, size: pageSize, status: null);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.map((p0) => OrderDeliverAdapter(p0)).toList();
    }
    return [];
  }
}

class WaitForSendingPage extends StatefulWidget {
  WaitForSendingPage({Key? key, this.params, this.enableNavigationBar = false})
      : super(key: key);
  final params;
  final bool enableNavigationBar;

  @override
  _WaitForSendingPageState createState() => _WaitForSendingPageState();
}

class _WaitForSendingPageState extends State<WaitForSendingPage> {
  WaitForSendingModel _model = WaitForSendingModel();

  /// 搜索控制器
  TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      body: ProviderWidget<WaitForSendingModel>(
        builder: buildBuyLog,
        model: _model,
        onModelReady: (model) => model.initData(),
        autoDispose: true,
        child: buildBuyLog(context, _model, null),
      ),
    );
  }

  Widget buildBuyLog(
      BuildContext context, WaitForSendingModel model, Widget? child) {
    // if (model.isBusy) {
    //   return SkeletonList(
    //     length: model.list.length,
    //     builder: (context, index) => CoinRankingListItemSkeleton(),
    //   );
    // }
    // return Text("我是列表,长度：" + model.list.length.toString());
    return Column(
      children: [
        /// 搜索
        SearchWidget(
          controller: _searchController,
          onEditingClick: (value) {
            NavigatorUtils.push<String>(
                    context, SearchIndexPageRoute(getKeyWorkResult: true))
                .then((value) {
              if (value == null) {
                return;
              }
              _searchController.text = value;
              _model.keyword = _searchController.text;
              _model.refresh();
            });
          },
        ),
        Expanded(
          child: CustomRefreshListWidget(
            productRealWidget: () {
              return ListView.separated(
                itemCount: model.list.length,
                separatorBuilder: (context, index) => Divider(
                  height: 1,
                ),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      // Navigator.of(context).push(
                      //   new MaterialPageRoute(builder: (context) => new TradeOfferDetail(offerId: item.offerId)),
                      // ).then((data) => {
                      //   if (data == 'refresh'){
                      //     model.refresh(),
                      //   }
                      // });
                    },
                    child: DeliverItem(
                      data: model.list[index],
                    ),
                  );
                },
              );
            },
            itemCount: model.list.length,
            stateModel: model,
            controller: model.refreshController,
            onRefresh: model.refresh,
            onLoading: model.loadMore,
          ),
        ),
      ],
    );
  }
}

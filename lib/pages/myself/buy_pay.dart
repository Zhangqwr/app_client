import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/widgets/custom_refresh_header.dart';
import 'package:cs2go_app/widgets/skeleton.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class BuyPayModel extends ViewStateRefreshListModel<Order> {
  @override
  Future<List<Order>> loadData({int pageNum = 1}) async {
    final api = getOpenapi().getOrderApi();
    const int status =
        1; // int | null/不传:全部,1待支付,等待,2待发货，待打款,3待收货,4已完成,5发货失败，打款失败,6超时取消
    Response<PageOrder> resp =
        await api.buyOrderLog(page: pageNum, size: pageSize, status: status);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.asList();
    }
    return [];
  }
}

class BuyPayPage extends StatefulWidget {
  const BuyPayPage({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _BuyPayPageState createState() => _BuyPayPageState();
}

class _BuyPayPageState extends State<BuyPayPage> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  static Logger logger = Logger();

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<BuyPayModel>(context);
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      key: scaffoldKey,
      appBar: AppBar(
        title: const Text("等待付款"),
        centerTitle: true,
        backgroundColor: AppColors.appBackground,
      ),
      body: ProviderWidget<BuyPayModel>(
        builder: buildBuyLog,
        model: model,
        onModelReady: (model) => model.initData(),
        autoDispose: true,
        child: buildBuyLog(context, model, null),
      ),
    );
  }

  Widget buildBuyLog(BuildContext context, BuyPayModel model, Widget? child) {
    if (model.isBusy) {
      return SkeletonList(
        length: model.list.length,
        builder: (context, index) => CoinRankingListItemSkeleton(),
      );
    }
    // return Text("我是列表,长度：" + model.list.length.toString() );
    return SmartRefresher(
        controller: model.refreshController,
        header: CustomRefreshHeader(),
        footer: RefresherFooter(),
        onRefresh: model.refresh,
        onLoading: model.loadMore,
        enablePullUp: true,
        child: ListView.separated(
            itemCount: model.list.length,
            separatorBuilder: (context, index) => const Divider(
                  indent: 10,
                  endIndent: 10,
                  height: 1,
                ),
            itemBuilder: (context, index) {
              Order item = model.list[index];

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
                child: buildNode(context, item),
              );
            }));
  }
}

Widget buildNode(BuildContext context, Order item) {
  return Container(
    margin: const EdgeInsets.only(bottom: 10, left: 10, right: 10),
    padding: const EdgeInsets.only(top: 16, left: 16, right: 16),
    decoration: BoxDecoration(
      color: AppColors.transactionBackground,
      //设置四周圆角 角度
      borderRadius: const BorderRadius.all(Radius.circular(6.0)),
      //设置四周边框
      border: Border.all(width: 1, color: AppColors.appBackground),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.only(bottom: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              Text(item.createTime.toString()),
              Text(item.orderId),
            ],
          ),
        ),
        const Divider(
          color: AppColors.settingArrow,
          height: 1,
        ),
      ],
    ),
  );
}

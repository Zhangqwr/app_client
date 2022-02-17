import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/widgets/accessory.dart';
import 'package:cs2go_app/widgets/custom_refresh_header.dart';
import 'package:cs2go_app/widgets/defaultCoverSheet.dart';
import 'package:cs2go_app/widgets/skeleton.dart';
import 'package:cs2go_app/widgets/yellowButton.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class BuyLogModel extends ViewStateRefreshListModel<Order> {
  @override
  Future<List<Order>> loadData({int pageNum = 1}) async {
    final api = getOpenapi().getOrderApi();
    //final int status = 0; // int | null/不传:全部,1待支付,等待,2待发货，待打款,3待收货,4已完成,5发货失败，打款失败,6超时取消
    Response<PageOrder> resp =
        await api.buyOrderLog(page: pageNum, size: pageSize);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.asList();
    }
    return [];
  }
}

class BuyLogPage extends StatefulWidget {
  BuyLogPage({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _BuyLogPageState createState() => _BuyLogPageState();
}

class _BuyLogPageState extends State<BuyLogPage> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  static Logger logger = Logger();

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<BuyLogModel>(context);
    return Scaffold(
      backgroundColor: AppColors.barBackground,
      key: scaffoldKey,
      appBar: AppBar(
        title: Text("购买记录"),
        elevation: 0.0,
        centerTitle: true,
        backgroundColor: AppColors.barBackground,
        actions: [
          IconButton(
            icon: IconFont(
              IconNames.icon_robot,
              size: 20,
            ),
            onPressed: () {
              print('消息');
            },
          ),
        ],
      ),
      body: ProviderWidget<BuyLogModel>(
        builder: buildBuyLog,
        model: model,
        onModelReady: (model) => model.initData(),
        autoDispose: true,
        child: buildBuyLog(context, model, null),
      ),
    );
  }

  Widget buildBuyLog(BuildContext context, BuyLogModel model, Widget? child) {
    // if (model.isBusy) {
    //   return SkeletonList(
    //     length: model.list.length,
    //     builder: (context, index) => CoinRankingListItemSkeleton(),
    //   );
    // }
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
            separatorBuilder: (context, index) => Divider(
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
    child: Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.createTime.toString(),
                style: TextStyle(
                  fontSize: 13,
                  color: Colours.ADColor("#666666"),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: Row(
                  children: [
                    // 物品图
                    Container(
                      decoration: new BoxDecoration(
                        borderRadius: new BorderRadius.all(Radius.circular(6)),
                        image: new DecorationImage(
                          image: new ExactAssetImage(Assets.images.itemBg.path),
                          fit: BoxFit.fill,
                        ),
                      ),
                      height: 72,
                      width: 110,
                      alignment: Alignment.center,
                      child: DefaultCoverSheet(
                        images: item.itemIcon.toString(),
                        height: 87,
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Container(
                        height: 60,
                        margin: EdgeInsets.only(left: 7),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.itemName.toString(),
                              style: TextStyle(
                                fontSize: 16,
                                color: Colours.ADColor("#14191E"),
                              ),
                            ),
                            Text(
                              '￥' + item.amount.toString(),
                              style: TextStyle(
                                fontSize: 13,
                                color: Colours.ADColor("#FFBB34"),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '3:23',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colours.ADColor("#666666"),
                          ),
                        ),
                        Text(
                          '等待买家发起报价',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colours.ADColor("#666666"),
                          ),
                        ),
                        YellowButtonWidget(
                          text: '继续支付',
                          width: 30,
                          height: 30,
                          onPressed: () {},
                        ),
                      ],
                    )
                  ],
                ),
              ),
              Row(
                children: [
                  Flexible(
                    flex: 1,
                    child: AccessoryAbrasion(
                      value: 0.3,
                      enableText: true,
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 6),
                          child: Column(
                            children: [
                              Image.asset(
                                Assets.images.printing.path,
                                height: 18,
                              ),
                              Text(
                                '100%',
                                style: TextStyle(
                                  color: Color(0xFF666666),
                                  fontSize: 10,
                                ),
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

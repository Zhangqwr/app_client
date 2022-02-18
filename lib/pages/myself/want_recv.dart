import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/myself/buy_log.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/widgets/accessory.dart';
import 'package:cs2go_app/widgets/custom_refresh_header.dart';
import 'package:cs2go_app/widgets/defaultCoverSheet.dart';
import 'package:cs2go_app/widgets/yellowButton.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class WantRecvPage extends StatefulWidget {
  WantRecvPage({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _WantRecvPageState createState() => _WantRecvPageState();
}

class _WantRecvPageState extends State<WantRecvPage> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  static Logger logger = Logger();

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<BuyLogModel>(context);
    return Scaffold(
      backgroundColor: AppColors.barBackground,
      key: scaffoldKey,
      appBar: AppBar(
        title: Text("等待收货"),
        elevation: 0.0,
        centerTitle: true,
        backgroundColor: AppColors.barBackground,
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
                          '等待您收货',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colours.ADColor("#666666"),
                          ),
                        ),
                        YellowButtonWidget(
                          text: '立即收货',
                          width: 30,
                          height: 30,
                          onPressed: () {},
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

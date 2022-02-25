import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/myself/buy_log.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/yellowButton.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

class SaleRecord extends StatefulWidget {
  SaleRecord({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _SaleRecordState createState() => _SaleRecordState();
}

class _SaleRecordState extends State<SaleRecord> {
  BuyLogModel model = BuyLogModel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("出售记录"),
        elevation: 0.0,
        centerTitle: true,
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
    return CustomRefreshListWidget(
      productRealWidget: () {
        return ListView.separated(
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
                      child: NetImage(
                        height: 87,
                        url: SteamUtils.buildImage(
                          withToken: item.itemIcon.toString(),
                        ),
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
                              overflow: TextOverflow.ellipsis,
                              maxLines: 2,
                              style: TextStyle(
                                fontSize: 14,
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
                    Padding(
                      padding: const EdgeInsets.only(left: 5),
                      child: Column(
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
                      ),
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

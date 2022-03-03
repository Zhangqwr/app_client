import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/order_enum_constants.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/yellowButton.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

class BuyLogModel extends ViewStateRefreshListModel<Order> {
  int orderStatus = 0; // 默认全部
  @override
  Future<List<Order>> loadData({int pageNum = 1}) async {
    final api = getOpenapi().getOrderApi();
    //final int status = 0; // int | null/不传:全部,1待支付,等待,2待发货，待打款,3待收货,4已完成,5发货失败，打款失败,6超时取消
    Response<PageOrder> resp = await api.buyOrderLog(
        status: orderStatus > 0 ? orderStatus : null,
        page: pageNum,
        size: pageSize);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.asList();
    }
    return [];
  }
}

class BuyLogPage extends StatefulWidget {
  BuyLogPage({Key? key, required this.orderStatus, this.params})
      : super(key: key);
  final params;
  final int orderStatus;

  @override
  _BuyLogPageState createState() => _BuyLogPageState();
}

sendSteamTradeOffer(BuildContext context, Order item) {
  // senderTradeUrl
  String title = Uri.encodeComponent("STEAM");
  String url = Uri.encodeComponent(item.senderTradeUrl!);
  NavigatorUtils.push(context, WebViewPageRoute(title: title, url: url,token:null));
}

String expireTimer(Order item){
  Duration? duration = item.expireTime?.difference(new DateTime.now());
  String rs = "";
  if(duration!=null){
    if(duration.inDays>0){
      rs = rs + duration.inDays.toString() + "天";
    }
    if(duration.inHours>0){
      rs = rs + duration.inHours.toString() + ":";
    }
    if(duration.inMinutes>0){
      rs = rs + duration.inMinutes.toString() + "";
    }
    if(duration.inSeconds>0){
      rs = rs + duration.inSeconds.toString() + ":";
    }
  }
  return rs;
}

class _BuyLogPageState extends State<BuyLogPage> {
  BuyLogModel model = BuyLogModel();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("购买记录"),
        elevation: 0.0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: IconFont(
              IconNames.icon_robot,
              size: 20,
            ),
            onPressed: () {
              NavigatorUtils.push(
                  context, TransactionQuotationAssistantPageRoute());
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
    model.orderStatus = widget.orderStatus;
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
                NavigatorUtils.push(
                    context, OrderDetailPageRoute(orderId: item.orderId));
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
      emptyShowImg: Assets.images.placeholder.placeholderEmptyRecord,
      emptyShowStr: '暂无订单',
    );
  }
}

Widget buildNode(BuildContext context, Order item) {
  List<Widget> itemrightWidgets = [
    Text(
      expireTimer(item),
      style: TextStyle(
        fontSize: 12,
        color: Colours.ADColor("#666666"),
      ),
    ),
    Text(
      OrderEnumConstants.orderBuyerTips[item.orderStatus!],
      style: TextStyle(
        fontSize: 12,
        color: Colours.ADColor("#666666"),
      ),
    ),
  ];

  if (OrderEnumConstants.orderOperationTexts[item.orderStatus!] != "") {
    itemrightWidgets.add(
      YellowButtonWidget(
        text: OrderEnumConstants.orderOperationTexts[item.orderStatus!],
        width: 30,
        height: 30,
        onPressed: () {
          switch (item.orderStatus!) {
            case 1:
              break;
            case 2:
              sendSteamTradeOffer(context, item);
              break;
            case 3:
              break;
            case 4:
              break;
            case 5:
              break;
            case 6:
              break;
            default:
              break;
          }
        },
      ),
    );
  }
  ;
  List<Widget> itemWidgets = [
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
        height: 66,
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
        children: itemrightWidgets,
      ),
    )
  ];

  return Container(
    child: Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.createTime.toString().split(".")[0],
                style: TextStyle(
                  fontSize: 13,
                  color: Colours.ADColor("#666666"),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: Row(
                  children: itemWidgets,
                ),
              ),
              Row(
                children: [
                  Flexible(
                    flex: 1,
                    child: AccessoryAbrasion(
                      value: item.exteriorValue != null?item.exteriorValue!.toDouble():0,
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

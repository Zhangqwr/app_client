import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/order_enum_constants.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/pages/order/order_utils.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/yellowButton.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

class BuyLogListItem extends StatefulWidget {
  const BuyLogListItem({Key? key, required this.item}) : super(key: key);

  final Order item;

  @override
  _BuyLogListItemState createState() => _BuyLogListItemState();
}

class _BuyLogListItemState extends State<BuyLogListItem> {
  late Order item;

  @override
  void initState() {
    super.initState();
    item = widget.item;
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> itemRightWidgets = [
      // Text(
      //   expireTimer(item),
      //   style: TextStyle(
      //     fontSize: 22,
      //     color: AppColors.fromHex("#666666"),
      //   ),
      // ),
      // Text(
      //   OrderEnumConstants.orderBuyerTips[item.orderStatus!],
      //   style: TextStyle(
      //     fontSize: 12,
      //     color: AppColors.fromHex("#666666"),
      //   ),
      // ),
    ];

    // print(OrderUtils.orderBuyerTips(item.orderStatus));

    if (OrderEnumConstants.orderOperationTexts[item.orderStatus!] != "") {
      itemRightWidgets.add(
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
    List<Widget> itemWidgets = [
      // 物品图
      Container(
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(6)),
          image: DecorationImage(
            image: ExactAssetImage(Assets.images.itemBg.path),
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
          margin: const EdgeInsets.only(left: 7),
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
                  color: AppColors.fromHex("#14191E"),
                ),
              ),
              Text(
                '￥' + item.amount.toString(),
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.fromHex("#FFBB34"),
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
          children: itemRightWidgets,
        ),
      )
    ];

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  item.createTime.toLocal().toString().split(".")[0],
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.fromHex("#666666"),
                  ),
                ),
              )
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Row(
              children: itemWidgets,
            ),
          ),
          Row(
            children: [
              item.exteriorValue != null
                  ? Flexible(
                      flex: 1,
                      child: AccessoryAbrasion(
                        value: item.exteriorValue!.toDouble(),
                        enableText: true,
                      ),
                    )
                  : Container(),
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
                          const Text(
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
    );
  }

  // String expireTimer(Order item) {
  //   DateTime? expireTime = item.expireTime?.toLocal();
  //   DateTime now = DateTime.now();
  //   Duration? duration = expireTime?.difference(now);
  //   String rs = "";
  //   if (duration != null) {
  //     if (duration.inDays > 0) {
  //       rs = rs + duration.inDays.toString() + "天";
  //     }
  //     if (duration.inHours > 0) {
  //       rs = rs + duration.inHours.toString() + ":";
  //     }
  //     if (duration.inMinutes > 0) {
  //       rs = rs + duration.inMinutes.toString() + ":";
  //     }
  //     if (duration.inSeconds > 0) {
  //       rs = rs +
  //           (duration.inSeconds - (duration.inMinutes * 60)).toString() +
  //           "";
  //     }
  //   }
  //   return rs;
  // }

  sendSteamTradeOffer(BuildContext context, Order item) {
    // senderTradeUrl
    String title = Uri.encodeComponent("STEAM");
    String url = Uri.encodeComponent(item.senderTradeUrl!);
    NavigatorUtils.push(
        context,
        WebViewPageRoute(
            title: title,
            url: url,
            token: null,
            initialCookies: SteamUtils.getSteamCookies()));
  }
}

import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/pages/order/order_utils.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/int_format.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion_sticker.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/counter.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/toast.dart';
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

  Widget _buildTopOrderStatus(OrderStatusEnum orderStatusEnum, Color color) {
    return Text(
      OrderUtils.orderBuyerTips(orderStatusEnum.statusCode),
      style: TextStyle(color: color, fontSize: 14),
    );
  }

  Widget _buildBottomOrderStatus(OrderStatusEnum orderStatusEnum, Color color) {
    return Text(
      OrderUtils.orderBuyerTips(orderStatusEnum.statusCode),
      softWrap: false,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(color: color, fontSize: 14),
    );
  }

  @override
  Widget build(BuildContext context) {
    // 顶部的订单状态
    Widget? topOrderStatus;
    // 顶部的订单状态
    Widget? bottomOrderStatus;
    OrderStatusEnum orderStatusEnum =
        OrderStatusExtension.getEnumByCode(item.orderStatus ?? 0);

    switch (orderStatusEnum) {
      case OrderStatusEnum.none:
        // TODO: Handle this case.
        break;
      case OrderStatusEnum.waitPay:
        bottomOrderStatus =
            _buildBottomOrderStatus(orderStatusEnum, AppColors.fromHex('#111111'));
        break;
      case OrderStatusEnum.waitSend:
        topOrderStatus =
            _buildTopOrderStatus(orderStatusEnum, AppColors.fromHex('#FF6B10'));
        break;
      case OrderStatusEnum.waitReceive:
        // TODO: Handle this case.
        break;
      case OrderStatusEnum.tradeSuccess:
        topOrderStatus =
            _buildTopOrderStatus(orderStatusEnum, AppColors.fromHex('#50CAA4'));
        break;
      case OrderStatusEnum.tradeError:
        topOrderStatus =
            _buildTopOrderStatus(orderStatusEnum, AppColors.fromHex('#F43040'));
        break;
      case OrderStatusEnum.overTime:
        // TODO: Handle this case.
        break;
      case OrderStatusEnum.waitConfirmSendOffer:
        bottomOrderStatus =
            _buildBottomOrderStatus(orderStatusEnum, AppColors.fromHex('#111111'));
        break;
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 顶部时间、订单状态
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
              ),
              if (topOrderStatus != null) topOrderStatus,
            ],
          ),
          Gaps.vGap10,
          // 基础信息（封面图等）
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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
                child: Container(
                  margin: const EdgeInsets.only(left: 7),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.max,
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
                      const SizedBox(
                        height: 12,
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
              )
            ],
          ),
          // 磨损印花信息
          AccessoryAbrasionSticker(
            exteriorValue: item.exteriorValue != null
                ? item.exteriorValue!.toDouble()
                : null,
            stickerJson: item.itemSnap?.stickerJson?.asList(),
          ),
          // 等待买家发起报价
          if (orderStatusEnum == OrderStatusEnum.waitConfirmSendOffer)
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Gaps.vGap10,
                // 倒计时、状态
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  color: AppColors.fromHex('#F6F7FA'),
                  child: Row(
                    children: [
                      Counter(
                        times: 10,
                        builder: buyLogItemCounterBuilder,
                        onFinished: () {
                          Flog('demo 计时器已结束');
                        },
                      ),
                      Gaps.hGap5,
                      if (bottomOrderStatus != null)
                        Expanded(child: bottomOrderStatus)
                    ],
                  ),
                ),
                // 操作按钮
                Gaps.vGap12,
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    BtnCustomWidget(
                      title: '发送报价',
                      padding: const EdgeInsets.symmetric(
                          horizontal: 15, vertical: 10),
                      onPressed: () {
                        toastInfo('发送报价');
                      },
                    )
                  ],
                )
              ],
            ),
          // 等待支付
          if (orderStatusEnum == OrderStatusEnum.waitPay)
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Gaps.vGap10,
                // 倒计时、状态
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.fromHex('#F6F7FA'),
                    borderRadius: BorderRadius.circular(3),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  child: Row(
                    children: [
                      Counter(
                        times: 10,
                        builder: buyLogItemCounterBuilder,
                        onFinished: () {
                          Flog('demo 计时器已结束');
                        },
                      ),
                      Gaps.hGap5,
                      if (bottomOrderStatus != null)
                        Expanded(child: bottomOrderStatus)
                    ],
                  ),
                ),
                // 操作按钮
                Gaps.vGap12,
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    BtnCustomWidget(
                      title: '继续支付',
                      titleColor: AppColors.primaryYellow,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 15, vertical: 10),
                      backgroundColor: Colors.transparent,
                      borderColor: AppColors.primaryYellow,
                      onPressed: () {
                        toastInfo('继续支付');
                      },
                    )
                  ],
                )
              ],
            )
        ],
      ),
    );
  }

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

  /// 购买记录的倒计时显示构造
  static Widget buyLogItemCounterBuilder(BuildContext context, int count) {
    return Text(
      count.counterFormatted,
      style: const TextStyle(
        fontSize: 14,
        color: AppColors.primaryYellow,
      ),
    );
  }
}

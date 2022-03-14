import 'package:cs2go_app/api/api_config.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/main.dart';
import 'package:cs2go_app/pages/order/order_extension.dart';
import 'package:cs2go_app/pages/order/order_status_enum.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/device_utils.dart' as d;
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/int_format.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion_sticker.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/counter.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

class BuyLogListItem extends StatefulWidget {
  const BuyLogListItem({
    Key? key,
    required this.orderBySell,
    required this.item,
  }) : super(key: key);
  // 是否是出售记录（否则是购买记录）
  final bool orderBySell;
  final Order item;

  @override
  _BuyLogListItemState createState() => _BuyLogListItemState();
}

class _BuyLogListItemState extends State<BuyLogListItem> {
  Order get item => widget.item;

  @override
  void initState() {
    super.initState();
  }

  // 生成顶部tips
  Widget _buildTopOrderStatus(OrderStatusEnum orderStatusEnum, Color color) {
    // print(widget.orderBySell);
    return Text(
      item.getStatusDescription() ?? '',
      style: TextStyle(color: color, fontSize: 14),
    );
  }

  // 生成底部tips
  Widget _buildBottomOrderStatus(OrderStatusEnum orderStatusEnum, Color color) {
    return Text(
      item.getStatusDescription() ?? '',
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
    // 订单状态
    OrderStatusEnum orderStatusEnum =
        OrderStatusExtension.getEnumByCode(item.orderStatus ?? 0);
    // 展示倒计时
    bool? showCounter;

    // 写死
    // orderStatusEnum = OrderStatusEnum.waitConfirmSendOffer;

    switch (orderStatusEnum) {
      case OrderStatusEnum.none:
        // TODO: Handle this case.
        break;
      case OrderStatusEnum.waitPay:
        bottomOrderStatus = _buildBottomOrderStatus(
            orderStatusEnum, AppColors.fromHex('#111111'));
        break;
      case OrderStatusEnum.waitSend:
        // 需要判断倒计时是否大于0
        showCounter = true;
        topOrderStatus =
            _buildTopOrderStatus(orderStatusEnum, AppColors.fromHex('#FF6B10'));
        break;
      case OrderStatusEnum.waitReceive:
        bottomOrderStatus = _buildBottomOrderStatus(
            orderStatusEnum, AppColors.fromHex('#111111'));
        break;
      case OrderStatusEnum.tradeSuccess:
        topOrderStatus =
            _buildTopOrderStatus(orderStatusEnum, AppColors.fromHex('#50CAA4'));
        break;
      case OrderStatusEnum.tradeError:
        topOrderStatus =
            _buildTopOrderStatus(orderStatusEnum, AppColors.fromHex('#F43040'));
        break;
      case OrderStatusEnum.waitConfirmSendOffer:
        showCounter = true;
        bottomOrderStatus = _buildBottomOrderStatus(
            orderStatusEnum, AppColors.fromHex('#111111'));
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
            exteriorValue: item.exteriorValue,
            stickerJson: item.itemSnap?.stickerJson?.asList(),
          ),
          // 显示计时器和提示信息
          if (showCounter == true || bottomOrderStatus != null)
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Gaps.vGap10,
                // 倒计时、状态
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.fromHex('#FFFFFF'),
                    borderRadius: BorderRadius.circular(3),
                  ),
                  child: Row(
                    children: [
                      // 定时器
                      if (showCounter == true)
                        Counter(
                          times: 10,
                          builder: buyLogItemCounterBuilder,
                          onFinished: () {
                            Flog('demo 计时器已结束');
                          },
                        ),
                      if (showCounter == true) Gaps.hGap10,
                      if (bottomOrderStatus != null)
                        Expanded(child: bottomOrderStatus)
                    ],
                  ),
                ),
              ],
            ),
          // 发送报价按钮
          if (orderStatusEnum == OrderStatusEnum.waitConfirmSendOffer) ...[
            Gaps.vGap12,
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                BtnCustomWidget(
                  title: '发送报价',
                  padding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  onPressed: () async {
                    Openapi a = Openapi(
                        dio: Dio(BaseOptions(
                          baseUrl: d.Device.isWeb
                              ? ApiConfig.webBaseURL
                              : ApiConfig.baseURL,
                          connectTimeout: 10000,
                          receiveTimeout: 10000,
                        )),
                        basePathOverride: d.Device.isWeb
                            ? ApiConfig.webBaseURL
                            : ApiConfig.baseURL,
                        interceptors: [cookieManager]);
                    final api = a.getMarketApi();

                    try {
                      Response<PackBool> resp = await api.confirmTrade(
                        confirmTrade:
                            ConfirmTrade((b) => b..orderId = item.orderId),
                      );
                      if (resp.statusCode == 200 && resp.data!.code == 0) {
                        if (resp.data!.data!) {
                          toastInfo("报价成功");
                        } else {
                          toastInfo("报价失败，订单已取消");
                        }
                      }
                      if (resp.statusCode == 200 && resp.data!.code != 0) {
                        toastInfo(resp.data!.msg!);
                      }
                    } catch (e) {
                      toastInfo(e.toString());
                    }
                  },
                )
              ],
            )
          ],
          // 等待支付
          if (orderStatusEnum == OrderStatusEnum.waitPay) ...[
            Gaps.vGap12,
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                BtnCustomWidget(
                  title: '继续支付',
                  titleColor: AppColors.primaryYellow,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  backgroundColor: Colors.transparent,
                  borderColor: AppColors.primaryYellow,
                  onPressed: () {
                    toastInfo('继续支付');
                  },
                )
              ],
            )
          ],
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

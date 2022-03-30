import 'package:cs2go_app/api/api_config.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/num.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/main.dart';
import 'package:cs2go_app/pages/order/order_extension.dart';
import 'package:cs2go_app/pages/order/order_status_action_enum.dart';
import 'package:cs2go_app/pages/order/order_status_enum.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/buy_utils.dart';
import 'package:cs2go_app/utils/device_utils.dart' as d;
import 'package:cs2go_app/utils/exceptions/operation_exception.dart';
import 'package:cs2go_app/utils/extension_context_loading.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/ornaments_display.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion_sticker.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_simple_cover.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:openapi/openapi.dart';

import '../../../api/api.dart';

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

  @override
  Widget build(BuildContext context) {
    // 订单状态显示
    Widget? orderStatusDescWidget = _buildOrderStatusWidget();
    // 展示动作按钮类型
    OrderStatusActionType btnActionType = OrderStatusActionType.none;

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
            ],
          ),
          Gaps.vGap10,
          // 基础信息（封面图等）
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 物品图
              SizedBox(
                height: 72,
                width: 110,
                child: AccessorySimpleCover(
                  url: SteamUtils.buildImage(
                      withToken: item.itemSnap?.imgUrl ?? ''),
                  rarityColor: showRarityStrColor(item.itemSnap?.rarity),
                  borderRadius: const BorderRadius.all(
                    Radius.circular(6),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  constraints: const BoxConstraints(
                    minWidth: 0,
                    minHeight: 72,
                  ),
                  padding:
                      const EdgeInsets.symmetric(vertical: 2, horizontal: 7),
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
                          fontSize: 12,
                          color: AppColors.fromHex("#14191E"),
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Text(
                        item.amount.toMoneyAsSymbol(),
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.primaryYellow,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // 右侧（倒计时、状态）
              Wrap(
                spacing: 5,
                direction: Axis.vertical,
                crossAxisAlignment: WrapCrossAlignment.end,
                children: [
                  orderStatusDescWidget,
                ],
              ),
            ],
          ),
          // 磨损印花信息
          AccessoryAbrasionSticker(
            exteriorValue: item.exteriorValue,
            stickerJson: item.itemSnap?.stickerJson?.asList(),
          ),
          // 显示计时器和提示信息
          // if (showCounter == true)
          //   Column(
          //     crossAxisAlignment: CrossAxisAlignment.end,
          //     children: [
          //       Gaps.vGap10,
          //       // 倒计时、状态
          //       Container(
          //         padding:
          //             const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          //         decoration: BoxDecoration(
          //           color: AppColors.fromHex('#FFFFFF'),
          //           borderRadius: BorderRadius.circular(3),
          //         ),
          //         child: Row(
          //           children: [
          //             // 定时器
          //             if (showCounter == true)
          //               Counter(
          //                 times: 10,
          //                 builder: buyLogItemCounterBuilder,
          //                 onFinished: () {
          //                   Log.d('demo 计时器已结束');
          //                 },
          //               ),
          //             if (showCounter == true) Gaps.hGap10,
          //           ],
          //         ),
          //       ),
          //     ],
          //   ),

          // 底部操作按钮
          if (btnActionType != OrderStatusActionType.none)
            ..._buildBtnAction(btnActionType),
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

  // 获取订单提示信息Widget
  Widget _buildOrderStatusWidget() {
    Color textColor = const Color(0xFF333333);
    final status = OrderStatusExtension.getEnumByCode(item.orderStatus);
    // 交易成功
    if (status == OrderStatusEnum.tradeSuccess) {
      textColor = const Color(0xFF50CAA4);
    }
    // 交易失败
    else if (status == OrderStatusEnum.tradeError) {
      textColor = const Color(0xFFF43040);
    }
    return Text(
      item.getTips(context).label ?? '',
      textAlign: TextAlign.end,
      style: TextStyle(color: textColor, fontSize: 10),
    );
  }

  /*
  创建动作按钮视图
  btnActionType 动作按钮类型
   */
  List<Widget> _buildBtnAction(OrderStatusActionType btnActionType) {
    BtnCustomWidget? btnAction;
    List<Widget> widgets = [Gaps.vGap12];

    switch (btnActionType) {
      case OrderStatusActionType.none:
        // TODO: Handle this case.
        break;
      case OrderStatusActionType.continueToPay:
        btnAction = BtnCustomWidget(
          title: S.current.continuePay,
          titleColor: AppColors.primaryYellow,
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          backgroundColor: Colors.transparent,
          borderColor: AppColors.primaryYellow,
          onPressed: _continueToPayMethod,
        );
        break;
      case OrderStatusActionType.sendQuotation:
        btnAction = BtnCustomWidget(
          title: S.current.sendOffer,
          titleColor: AppColors.primaryYellow,
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          backgroundColor: Colors.transparent,
          borderColor: AppColors.primaryYellow,
          onPressed: () async {
            _sendQuotationMethod(item.orderId);
          },
        );
        break;
      case OrderStatusActionType.confirmQuotation:
        btnAction = BtnCustomWidget(
          title: S.current.confirmOffer,
          titleColor: AppColors.primaryYellow,
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          backgroundColor: Colors.transparent,
          borderColor: AppColors.primaryYellow,
          onPressed: () {
            toastInfo(S.current.confirmOffer);
          },
        );
        break;
    }

    if (btnAction != null) {
      widgets.add(Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [btnAction],
      ));
    }
    return widgets;
  }

  /*
  继续支付方法
   */
  void _continueToPayMethod() {
    // 展示支付页面
    openPayView(
      context: context,
      amount: item.amount.toString(),
      onPay: (String payType) async {
        var ret = await buyMarket(context, payType: payType, marketId: item.id);
        if (ret != null && ret.code == 0) {
          Navigator.pop(context, false);
          // 提示支付成功，提醒继续发起报价
          _sendQuotationMethod(ret.data);
        }
      },
    );
  }

  /*
  发送报价方法
   */
  void _sendQuotationMethod(String? orderId) {
    AppDialog(
      title: S.current.paymentSuccessful,
      contentWidgets: [
        Center(
          child: Text(
            S.current.paySucSendOfferNotice,
            textAlign: TextAlign.center,
          ),
        )
      ],
      actions: [
        AppDialogAction.confirm(
          title: S.current.sendOffer,
          onTap: () async {
            context.showLoading();
            try {
              Openapi openApi = Openapi(
                  dio: Dio(BaseOptions(
                    baseUrl: d.Device.isWeb
                        ? ApiConfig.webBaseURL
                        : ApiConfig.baseURL,
                    connectTimeout: 10000,
                    receiveTimeout: 10000,
                  )),
                  basePathOverride:
                      d.Device.isWeb ? ApiConfig.webBaseURL : ApiConfig.baseURL,
                  interceptors: [cookieManager]);
              final api = openApi.getMarketApi();
              Response<PackConfirmTradeResponse> resp = await api.confirmTrade(
                confirmTrade: ConfirmTrade((b) => b..orderId = orderId),
              );

              bool needSendTradeOffer = resp.data!.data!.offerSentType == 2;
              Navigator.pop(context, false);
              if (needSendTradeOffer) {
                final response = await getOpenapi()
                    .getTradeOfferApi()
                    .tradeOfferRequestByOrder(orderId: orderId!, clientType: 2);
                if (!response.isSuccess) {
                  _presentConfigBuyErrDialog(context, null);
                }
                if (response.data!.code != 0) {
                  _presentConfigBuyErrDialog(context, null);
                }
                PackTradeOfferRequest? tradeOfferRequest = response.data;
                if (null != tradeOfferRequest &&
                    null != tradeOfferRequest.data) {
                  List<String> orderIds = orderId.split(",");
                  bool rs = await SteamUtils.sendSteamTradeOfferByRequest(
                      orderIds,1, tradeOfferRequest.data!);
                  if (rs) {
                    context.hideLoading();
                    AppDialog(
                      title: S.current.sendOfferSuc,
                      contentWidgets: [
                        Center(
                          child: Text(
                            S.current.sendOfferSucNotice,
                            textAlign: TextAlign.center,
                          ),
                        )
                      ],
                      actions: [
                        AppDialogAction.cancel(
                          title: S.current.close,
                          onTap: () {
                            Navigator.pop(context, false);
                          },
                        ),
                      ],
                    ).present(context).then(
                          (v) => Log.d('你点击了$v'),
                        );
                  }
                }
              } else {
                if (resp.statusCode == 200 &&
                    resp.data!.code == 0 &&
                    resp.data!.data!.success) {
                  context.hideLoading();
                  AppDialog(
                    title: S.current.sendOfferSuc,
                    contentWidgets: [
                      Center(
                        child: Text(
                          S.current.sendOfferSucNotice,
                          textAlign: TextAlign.center,
                        ),
                      )
                    ],
                    actions: [
                      AppDialogAction.cancel(
                        title: S.current.close,
                        onTap: () {
                          Navigator.pop(context, false);
                        },
                      ),
                    ],
                  ).present(context).then(
                        (v) => Log.d('你点击了$v'),
                      );
                } else {
                  _presentConfigBuyErrDialog(context, null);
                }
              }
            } on OperationException catch (e) {
              if (e.needSteamLogin) {
                SteamUtils.gotoSteamLogin(context);
              }
              toastInfo(e.msg);
            } catch (e) {
              Navigator.pop(context, false);
              _presentConfigBuyErrDialog(context, null);
            }finally {
              context.hideLoading();
            }
          },
        ),
      ],
    ).present(context).then((v) => Log.d('你点击了$v'));
  }

  /*
  展示购买错误信息
  title 自定义标题信息
   */
  _presentConfigBuyErrDialog(BuildContext context, String? title) {
    AppDialog(
      title: S.current.buyError,
      contentWidgets: [
        if (title != null)
          Center(
            child: Text(
              title,
              textAlign: TextAlign.center,
            ),
          )
      ],
      delayed: AppDialog.defaultDelay,
      actions: [
        AppDialogAction.confirm(
          title: S.of(context).commonBtnTitleConfirm,
          onTap: () {
            Navigator.pop(context, false);
          },
        ),
      ],
    ).present(context);
  }

  /// 购买记录的倒计时显示构造
// static Widget buyLogItemCounterBuilder(BuildContext context, int count) {
//   return Text(
//     count.counterFormatted,
//     style: const TextStyle(
//       fontSize: 14,
//       color: AppColors.primaryYellow,
//     ),
//   );
// }
}

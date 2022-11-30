import 'dart:async';
import 'dart:convert';

import 'package:auto_route/auto_route.dart';

// import 'dart:typed_data';
// import 'dart:ui' as ui;

import 'package:cs2go_app/constants/business_type.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/order/order_status_enum.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/int_format.dart';
import 'package:cs2go_app/utils/tool/event_tracker_wallet.dart';
import 'package:cs2go_app/utils/utils.dart';
import 'package:cs2go_app/widgets/counter.dart';
import 'package:cs2go_app/widgets/getPriceShow.dart';
import 'package:cs2go_app/widgets/my_wrap.dart';
import 'package:cs2go_app/widgets/safe_area_bottom_single_button.dart';
import 'package:cs2go_app/widgets/state_future_builder.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import 'package:decimal/decimal.dart';
import 'package:openapi/openapi.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../../api/api.dart';

/// prompt pay页面
class PromptPayPage extends StatefulWidget {
  const PromptPayPage(
      @QueryParam("qrcode") this.qrcode,
      @QueryParam("businessType") this.businessType,
      @QueryParam("url") this.url,
      @QueryParam("currency") this.currency,
      {Key? key})
      : super(key: key);

  final String? qrcode;
  final int? businessType;
  final String? url;
  final String? currency;

  @override
  _PromptPayPageState createState() => _PromptPayPageState();
}

class _PromptPayPageState extends State<PromptPayPage> {
  String amount = "-";
  Decimal fee = Decimal.parse("999999.99");
  Timer? checkStatusTimer;
  int countDownSeconds = 900;
  DateTime? initialDate = DateTime.now();
  int status = 0;
  DateTime? expireTime = DateTime.now();

  // 将参数处理成枚举值
  late BusinessTypeEnum _businessType;

  late Future<Order?> order;
  late Future<Recharge?> recharge;
  late String encodedOrderId;
  late String qrCodeImg;

  GlobalKey _repaintKey = GlobalKey();

  /// 倒计时格式
  static Widget counterBuilder(BuildContext context, int count) {
    return Text(
      count.counterMinuteFormatted,
      style: TextStyle(
        fontSize: 22.customFit,
        color: AppColors.color666,
      ),
    );
  }

  int calSecondsLeft(DateTime? expireTime) {
    if (expireTime == null) {
      return 0;
    }
    DateTime? currentTime = DateTime.now();
    int millisecondsLeft =
        expireTime.millisecondsSinceEpoch - currentTime.millisecondsSinceEpoch;
    int secondsLeft = millisecondsLeft <= 0 ? 0 : millisecondsLeft ~/ 1000;
    return secondsLeft;
  }

  /// 倒计时
  Widget futureCounter(BuildContext context) {
    if (_businessType == BusinessTypeEnum.buy ||
        _businessType == BusinessTypeEnum.buyDqf) {
      return Container(
          alignment: Alignment.center,
          width: 40,
          height: 15,
          child: StateFutureBuilder<Order?>(
            future: order,
            builder: (BuildContext context, Order? order) {
              expireTime = order?.expireTime;
              status = order?.orderStatus ?? 1;
              return Counter(
                times: status == OrderStatusEnum.waitPay.statusCode
                    ? calSecondsLeft(expireTime)
                    : 0,
                builder: counterBuilder,
                onFinished: () {
                  // toastInfo(S.current.payTimeout);
                },
              );
            },
            errorWidgetBuilder: (BuildContext context, Object error) {
              return SelectableText(
                "${error.asErrorString()},${S.current.pleaseRetry}",
                onTap: () {
                  setState(() {
                    order = getOrderInfo(encodedOrderId);
                  });
                },
              );
            },
          ));
    } else if (_businessType == BusinessTypeEnum.recharge) {
      return Container(
          alignment: Alignment.center,
          width: 40,
          height: 15,
          child: StateFutureBuilder<Recharge?>(
            future: recharge,
            builder: (BuildContext context, Recharge? recharge) {
              expireTime = recharge?.expireTime;
              status = recharge?.orderStatus ?? 1;
              return Counter(
                times: status == OrderStatusEnum.waitPay.statusCode
                    ? calSecondsLeft(expireTime)
                    : 0,
                builder: counterBuilder,
                onFinished: () {
                  // toastInfo(S.current.payTimeout);
                },
              );
            },
            errorWidgetBuilder: (BuildContext context, Object error) {
              return SelectableText(
                "${error.asErrorString()},${S.current.pleaseRetry}",
                onTap: () {
                  setState(() {
                    recharge = getRechargeInfo(encodedOrderId);
                    recharge.then((value) => setState(() {
                          fee = Decimal.parse(value!.fee.toString());
                        }));
                  });
                },
              );
            },
          ));
    }
    return Container(width: 20, height: 15);
  }

  Future<Recharge?> getRechargeInfo(String orderId) async {
    final api = BaseNetWork.instance.openapi.getAccountApi();
    try {
      Response<Recharge> resp = await api.rechargeInfo(encodedSearch: orderId);
      if (resp.statusCode == 200 && resp.data != null) {
        return resp.data!;
      }
    } catch (e) {
      Log.d(e);
    }
    return null;
  }

  Future<Order?> getOrderInfo(String orderId) async {
    final api = BaseNetWork.instance.openapi.getOrderApi();
    try {
      Response<PackOrder> resp = await api.orderInfo(orderId: orderId);
      if (resp.statusCode == 200 && resp.data != null) {
        return resp.data!.data;
      }
    } catch (e) {
      Log.d(e);
    }
    return null;
  }

  /// 定期检查支付单状态（通过url查询）
  Future<void> doCheck() async {
    /// TODO: orderId加密
    /// 根据业务类型（1：充值 3：购买 6：购买dqf）
    switch (_businessType) {
      case BusinessTypeEnum.recharge:
        Recharge? ret = await getRechargeInfo(encodedOrderId);
        if (ret?.orderStatus == OrderStatusEnum.successful.statusCode) {
          EventTrackerWallet.rechargeSuccess(amount.toDoubleOr(0));
          checkStatusTimer?.cancel();
          NavigatorUtils.replaceRoute(
              context, PayResultPageRoute(rechargeInfo: ret));
        } else if (ret?.orderStatus == OrderStatusEnum.failed.statusCode) {
          EventTrackerWallet.rechargeFail();
          checkStatusTimer?.cancel();
          setState(() {
            status = OrderStatusEnum.failed.statusCode;
          });
        } else {
          setState(() {});
        }
        break;
      case BusinessTypeEnum.buy:
        Order? ret = await getOrderInfo(encodedOrderId);
        if (ret?.orderStatus == OrderStatusEnum.waitSend.statusCode ||
            ret?.orderStatus == OrderStatusEnum.successful.statusCode ||
            ret?.orderStatus == OrderStatusEnum.waitReceive.statusCode) {
          checkStatusTimer?.cancel();
          Navigator.of(context).pop(ret?.orderId);
        } else if (ret?.orderStatus == OrderStatusEnum.failed.statusCode) {
          checkStatusTimer?.cancel();
          setState(() {
            status = OrderStatusEnum.failed.statusCode;
          });
        } else {
          setState(() {});
        }
        break;
      case BusinessTypeEnum.buyDqf:
        Order? ret = await getOrderInfo(encodedOrderId);
        if (ret?.orderStatus == OrderStatusEnum.waitReceive.statusCode ||
            ret?.orderStatus == OrderStatusEnum.successful.statusCode ||
            ret?.orderStatus == OrderStatusEnum.waitSend.statusCode) {
          checkStatusTimer?.cancel();
          Navigator.of(context).pop(ret?.orderId);
        } else if (ret?.orderStatus == OrderStatusEnum.failed.statusCode) {
          checkStatusTimer?.cancel();
          setState(() {
            status = OrderStatusEnum.failed.statusCode;
          });
        } else {
          setState(() {});
        }
        break;
      default:
        break;
    }
  }

  /// 截图
  // Future<Uint8List?> _getImageData() async {
  //   BuildContext? buildContext = _repaintKey.currentContext;
  //   if (buildContext != null) {
  //     RenderRepaintBoundary? boundary =
  //         buildContext.findRenderObject() as RenderRepaintBoundary?;
  //     if (boundary!.debugNeedsPaint) {
  //       await Future.delayed(Duration(milliseconds: 20));
  //       return _getImageData();
  //     }
  //     double dpr = MediaQuery.of(context).devicePixelRatio;
  //     ui.Image image = await boundary.toImage(pixelRatio: dpr);
  //     ByteData? byteData =
  //         await image.toByteData(format: ui.ImageByteFormat.png);
  //     Uint8List imageBytes = byteData!.buffer.asUint8List();
  //     return imageBytes;
  //   }
  // }

  /// 点击保存图片
  // void _doScreenShot() async {
  // Uint8List? data = await _getImageData();
  // _images.add(data);
  // }

  @override
  initState() {
    super.initState();

    _businessType =
        BusinessTypeEnumExtension.getEnumByCode(widget.businessType);

    /// 从url中截取金额
    amount = widget.url!.replaceAll("https://pay.sn/cs2go/", "").split("/")[0];

    // 从url中截取订单ID
    encodedOrderId = widget.url!
        .replaceAll("https://pay.sn/cs2go/", "")
        .split("/")[1]
        .split("%2C")[0];

    // 初始化对应的数据对象
    if (_businessType == BusinessTypeEnum.buy ||
        _businessType == BusinessTypeEnum.buyDqf) {
      order = getOrderInfo(encodedOrderId);
    } else if (_businessType == BusinessTypeEnum.recharge) {
      recharge = getRechargeInfo(encodedOrderId);
      recharge.then((value) => setState(() {
            fee = Decimal.parse(value!.fee.toString());
          }));
    }
    checkStatusTimer ??= Timer.periodic(const Duration(seconds: 5), (timer) {
      doCheck();
    });
  }

  @override
  void dispose() {
    checkStatusTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MyWrap.myScaffold(
      "Prompt Pay",
      context,
      SafeArea(
          child: RepaintBoundary(
        key: _repaintKey,
        child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(children: [
              Expanded(
                  child: Column(children: [
                // 支付剩余时间
                Container(
                  margin: const EdgeInsets.only(top: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(S.current.leftTimeToPay + "  ",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: AppColors.color666,
                              fontSize: 22.customFit)),
                      futureCounter(context),
                    ],
                  ),
                ),
                // 金额
                Container(
                  margin: const EdgeInsets.only(top: 0),
                  child: GetPriceShowWidget(
                      price: amount.toDoubleOr(0),
                      priceSize: 76,
                      currency: widget.currency,
                      currencySize: 40,
                      fontWeight: FontWeight.w500),
                ),
                // 总支付
                Container(
                  margin: const EdgeInsets.only(top: 0),
                  child: Text(
                      S.current.totalToPay +
                          ":" +
                          amount.insertSymbolAtStart(
                              currency: widget.currency) +
                          "\n" +
                          ((fee.compareTo(Decimal.zero) > 0)
                              ? S.current.serviceFee +
                                  ":" +
                                  fee.toString().insertSymbolAtStart()
                              : S.current.noFeeInPromotionPeriod),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: AppColors.color666, fontSize: 22.customFit)),
                ),
                // 付款二维码
                Container(
                  width: 400.customFit,
                  height: 400.customFit,
                  margin: const EdgeInsets.only(top: 20),
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(0), //圆角度数
                      child: Image.memory(
                        const Base64Decoder()
                            .convert(widget.qrcode!.split(',')[1]),
                      )),
                ),
                // 截图引导
                Container(
                  margin: const EdgeInsets.only(top: 20),
                  child: Text(S.current.promptPayTip,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: AppColors.color333, fontSize: 26.customFit)),
                ),
                // 充值平台介绍
                Container(
                    margin: const EdgeInsets.only(top: 10),
                    child: SelectableText(S.current.whatIs + " prompt pay ?",
                        textAlign: TextAlign.center, onTap: () {
                      launchUrlString("https://promptpay.scb/home",
                          mode: LaunchMode.externalApplication);
                    },
                        style: const TextStyle(
                            color: AppColors.color666,
                            decoration: TextDecoration.underline))),
                const Spacer(),
                SafeAreaBottomSingleButton(
                    title: status == OrderStatusEnum.failed.statusCode
                        ? S.of(context).commonBtnTitleBack
                        : S.of(context).waitingToPay,
                    onPressed: status == OrderStatusEnum.failed.statusCode
                        ? () async {
                            NavigatorUtils.goBack(context);
                          }
                        : null),
              ])),
            ])),
      )),
    );
  }
}

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:cs2go_app/constants/colors.dart';
import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/order/order_status_enum.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/int_format.dart';
import 'package:cs2go_app/widgets/counter.dart';
import 'package:cs2go_app/widgets/my_wrap.dart';
import 'package:cs2go_app/widgets/safe_area_bottom_single_button.dart';
import 'package:cs2go_app/widgets/state_future_builder.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:openapi/openapi.dart';
import 'package:url_launcher/url_launcher.dart';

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
  Timer? checkStatusTimer;
  int countDownSeconds = 900;
  DateTime? initialDate = DateTime.now();
  int status = 0;
  DateTime? expireTime = DateTime.now();

  late Future<Order?> order;
  late Future<Recharge?> recharge;
  late String encodedOrderId;
  late String qrCodeImg;

  GlobalKey _repaintKey = GlobalKey();

  /// 从url中截取金额
  void getAmount() {
    setState(() {
      amount =
          widget.url!.replaceAll("https://pay.sn/cs2go/", "").split("/")[0];
    });
  }

  /// 倒计时格式
  static Widget counterBuilder(BuildContext context, int count) {
    return Text(
      count.counterMinuteFormatted,
      style: const TextStyle(
        fontSize: 12,
        color: Colors.grey,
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
    if (widget.businessType == 3 || widget.businessType == 6) {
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
    } else if (widget.businessType == 1) {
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
    switch (widget.businessType) {
      case 1:
        Recharge? ret = await getRechargeInfo(encodedOrderId);
        if (ret?.orderStatus == OrderStatusEnum.successful.statusCode) {
          checkStatusTimer?.cancel();
          NavigatorUtils.replaceRoute(
              context, PayResultPageRoute(rechargeInfo: ret));
        } else if (ret?.orderStatus == OrderStatusEnum.failed.statusCode) {
          checkStatusTimer?.cancel();
          setState(() {
            status = OrderStatusEnum.failed.statusCode;
          });
        } else {
          setState(() {});
        }
        break;
      case 3:
        Order? ret = await getOrderInfo(encodedOrderId);
        if (ret?.orderStatus == OrderStatusEnum.waitSend.statusCode ||
            ret?.orderStatus == OrderStatusEnum.successful.statusCode ||
            ret?.orderStatus == OrderStatusEnum.waitReceive.statusCode) {
          checkStatusTimer?.cancel();
          Navigator.of(context).pop(ret!.orderId);
        } else if (ret?.orderStatus == OrderStatusEnum.failed.statusCode) {
          checkStatusTimer?.cancel();
          setState(() {
            status = OrderStatusEnum.failed.statusCode;
          });
        } else {
          setState(() {});
        }
        break;
      case 6:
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
  Future<Uint8List?> _getImageData() async{
    BuildContext? buildContext = _repaintKey.currentContext;
    if(buildContext != null){
      RenderRepaintBoundary? boundary = buildContext.findRenderObject() as RenderRepaintBoundary?;
      if(boundary!.debugNeedsPaint){
        await Future.delayed(Duration(milliseconds: 20));
        return _getImageData();
      }
      double dpr =  MediaQuery.of(context).devicePixelRatio;
      ui.Image image = await boundary.toImage(pixelRatio: dpr);
      ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      Uint8List imageBytes = byteData!.buffer.asUint8List();
      return imageBytes;
    }
  }

  /// 点击保存图片
  void _doScreenShot() async{
    Uint8List? data = await _getImageData();
    // _images.add(data);
  }

  @override
  initState() {
    super.initState();
    getAmount();

    setState(() {
      encodedOrderId = widget.url!
          .replaceAll("https://pay.sn/cs2go/", "")
          .split("/")[1]
          .split("%2C")[0];
    });
    if (widget.businessType == 3 || widget.businessType == 6) {
      order = getOrderInfo(encodedOrderId);
    } else if (widget.businessType == 1) {
      recharge = getRechargeInfo(encodedOrderId);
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
    final size = MediaQuery.of(context).size;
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
                      Container(
                        width: size.width,
                        margin: const EdgeInsets.only(top: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(S.current.leftTimeToPay + "  ",
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    color: Colors.grey, fontSize: 12)),
                            futureCounter(context),
                          ],
                        ),
                      ),
                      Container(
                        width: size.width,
                        margin: const EdgeInsets.only(top: 0),
                        child: Text(
                            amount.insertSymbolAtStart(currency: widget.currency),
                            textAlign: TextAlign.center,
                            style:
                            const TextStyle(color: Colors.black, fontSize: 40)),
                      ),
                      Container(
                        width: size.width,
                        margin: const EdgeInsets.only(top: 0),
                        child: Text(
                            S.current.totalToPay +
                                amount.insertSymbolAtStart(
                                    currency: widget.currency) +
                                "\n" +
                                S.current.noFeeInPromotionPeriod,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.grey, fontSize: 12)),
                      ),
                      Container(
                        width: 200,
                        margin: const EdgeInsets.only(top: 20),
                        child: ClipRRect(
                            borderRadius: BorderRadius.circular(10), //圆角度数
                            child: Image.memory(
                              const Base64Decoder()
                                  .convert(widget.qrcode!.split(',')[1]),
                              width: 200,
                              height: 200,
                            )),
                      ),
                      Container(
                        width: size.width,
                        margin: const EdgeInsets.only(top: 20),
                        child: Text(S.current.promptPayTip,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.black)),
                      ),
                      Container(
                          width: size.width,
                          margin: const EdgeInsets.only(top: 20),
                          child: SelectableText(S.current.whatIs + " prompt pay ?",
                              textAlign: TextAlign.center, onTap: () {
                                launch(
                                  "https://promptpay.scb/home",
                                  forceSafariVC: false,
                                  forceWebView: false,
                                );
                              },
                              style: const TextStyle(
                                  color: AppColors.color666,
                                  decoration: TextDecoration.underline))),
                      Expanded(child: ListView()),
                      SafeAreaBottomSingleButton(
                          title: status == OrderStatusEnum.failed.statusCode
                              ? S.of(context).commonBtnTitleBack
                              : S.of(context).waitingToPay,
                          // buttonBackgroundColor: Colors.red,
                          onPressed: status == OrderStatusEnum.failed.statusCode
                              ? () async {
                            NavigatorUtils.goBack(context);
                          }
                              : null),
                    ])),
              ])),
        )

      ),
    );
  }
}

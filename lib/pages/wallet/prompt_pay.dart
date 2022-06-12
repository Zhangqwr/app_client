import 'dart:async';
import 'dart:convert';

import 'package:cs2go_app/constants/colors.dart';
import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/order/order_status_enum.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/int_format.dart';
import 'package:cs2go_app/widgets/counter.dart';
import 'package:cs2go_app/widgets/my_wrap.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:cs2go_app/widgets/toast.dart';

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
  DateTime initialDate = DateTime.now();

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
    /// 根据业务类型（1：充值 2：购买 6：购买dqf）
    switch (widget.businessType) {
      case 1:
        String encodedOrderId = widget.url!
            .replaceAll("https://pay.sn/cs2go/", "")
            .split("/")[1]
            .split("%2C")[0];
        Recharge? ret = await getRechargeInfo(encodedOrderId);
        if (ret!.orderStatus == OrderStatusEnum.successful.statusCode) {
          checkStatusTimer?.cancel();

          NavigatorUtils.replaceRoute(
              context, PayResultPageRoute(rechargeInfo: ret));
        }
        break;
      case 2:
        String encodedOrderId = widget.url!
            .replaceAll("https://pay.sn/cs2go/", "")
            .split("/")[1]
            .split("%2C")[0];
        Order? ret = await getOrderInfo(encodedOrderId);
        if (ret?.orderStatus == OrderStatusEnum.waitSend.statusCode ||
            ret?.orderStatus == OrderStatusEnum.successful.statusCode ||
            ret?.orderStatus == OrderStatusEnum.waitReceive.statusCode) {
          checkStatusTimer?.cancel();
          Navigator.of(context).pop(ret!.orderId);
        }
        break;
      case 6:
        String encodedOrderId = widget.url!
            .replaceAll("https://pay.sn/cs2go/", "")
            .split("/")[1]
            .split("%2C")[0];
        Order? ret = await getOrderInfo(encodedOrderId);
        if (ret?.orderStatus == OrderStatusEnum.waitReceive.statusCode ||
            ret?.orderStatus == OrderStatusEnum.successful.statusCode ||
            ret?.orderStatus == OrderStatusEnum.waitSend.statusCode) {
          checkStatusTimer?.cancel();
          Navigator.of(context).pop(ret?.orderId);
        }
        break;
      default:
        break;
    }
  }

  @override
  initState() {
    super.initState();
    getAmount();
    checkStatusTimer ??= Timer.periodic(const Duration(seconds: 3), (timer) {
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
        child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(children: [
              Expanded(
                  child: Column(children: [
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(top: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(S.current.leftTimeToPay + "  ",
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              color: Colors.grey, fontSize: 12)),
                      Counter(
                        times: countDownSeconds,
                        baseDate: initialDate,
                        builder: counterBuilder,
                        onFinished: () {
                          checkStatusTimer?.cancel();
                          toastInfo(S.current.payTimeout);
                          Navigator.of(context).pop();
                        },
                      ),
                    ],
                  ),
                ),
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(top: 0),
                  child: Text(
                      amount.insertSymbolAtStart(currency: widget.currency),
                      textAlign: TextAlign.center,
                      style:
                          const TextStyle(color: Colors.black, fontSize: 40)),
                ),
                Container(
                  width: double.infinity,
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
                  width: double.infinity,
                  margin: const EdgeInsets.only(top: 20),
                  child: Text(S.current.promptPayTip,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.black)),
                ),
                Container(
                    width: double.infinity,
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
                            decoration: TextDecoration.underline)))
              ])),
            ])),
      ),
    );
  }
}

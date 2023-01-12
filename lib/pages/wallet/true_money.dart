import 'dart:async';
import 'dart:io';

import 'package:auto_route/auto_route.dart';
// import 'dart:typed_data';
// import 'dart:ui' as ui;

import 'package:cs2go_app/constants/business_type.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/extensions/build_context.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/order/order_status_enum.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/int_format.dart';
import 'package:cs2go_app/utils/tool/event_tracker_wallet.dart';
import 'package:cs2go_app/utils/utils.dart';
import 'package:cs2go_app/widgets/counter.dart';
import 'package:cs2go_app/widgets/my_wrap.dart';
import 'package:cs2go_app/widgets/state_future_builder.dart';
import 'package:decimal/decimal.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:openapi/openapi.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../api/api.dart';
import '../../constants/fonts.dart';
import '../../constants/gaps.dart';
import '../../constants/webview_constants.dart';
import '../../gen/assets.gen.dart';
import '../../widgets/btn_custom_widget.dart';
import '../../widgets/toast.dart';
import '../settings/verification_code_timer_widget.dart';

/// true money页面
class TrueMoneyPage extends StatefulWidget {
  const TrueMoneyPage(
      @QueryParam("money") this.money,
      @QueryParam("fee") this.fee,
      @QueryParam("businessType") this.businessType,
      @QueryParam("currency") this.currency,
      {Key? key})
      : super(key: key);

  final Decimal? money;
  final Decimal? fee;
  final int? businessType;
  final String? currency;

  @override
  _TrueMoneyPageState createState() => _TrueMoneyPageState();
}

List<String> stepOneJSList = [
  "document.getElementsByName(\"email\")[0].value=\"test2@test.com\"",
  "document.getElementsByName(\"telno\")[0].value=\"\"",
  "document.getElementsByClassName(\"btn-maxwidth\")[0].click()"
];

List<String> stepTwoJSList = [
  "document.getElementById(\"LiAliPayWeChatPay_Scrollbar\").click()",
  "document.getElementById(\"LiTrueWallet_Scrollbar\").click()",
  "document.getElementById(\"ctl00_main_TxtTrueWalletName\").value=\"csgo\"",
  "document.getElementById(\"ctl00_main_truewalletBTN\").click()"
];

String stepThreeJS = "document.getElementById(\"otp\").value=\"csgo\"";
const String stepFiveJS = "document.getElementsByName(\"otp_ref\")[0].value";
const String stepSixJS = "href=\"/tmapi/tm/otp\"";
const String stepSevenJS = "document.getElementById(\"agreement\").click()";
const String stepEightJS = "document.getElementById(\"submitForm\").click()";
const String stepNineJS = "document.location.reload();";
const String stepResultSuccessJS =
    "document.documentElement.outerHTML.indexOf(\"Successful\")";
const String stepResultFailJS =
    "document.documentElement.outerHTML.indexOf(\"Fail\")";

const String errorJS = "Payment Failed";
const String initialJS = "window.location.href=";
String detail = "";

class _TrueMoneyPageState extends State<TrueMoneyPage> {
  /// webview 相关
  final Completer<WebViewController> _controller =
      Completer<WebViewController>();
  late WebViewController webViewController;
  int _progressValue = 0;

  final _phoneEditingController = TextEditingController(text: '');
  var legalPhoneInput = false;
  final _otpEditingController = TextEditingController(text: '');
  var legalOTPInput = false;
  String amount = "-";
  Decimal fee = Decimal.parse("999999.99");
  Timer? checkStatusTimer;
  int countDownSeconds = 900;
  DateTime? initialDate = DateTime.now();
  int status = 0;
  DateTime? expireTime = DateTime.now();
  int stage = 1; // 1:输入手机号 2: 输入otp 3: 支付结果(成功) 4：支付结果（失败）
  bool loading = false;
  String otpRef = "";
  late Future<Recharge?> recharge;

  /// 国家代码(写死泰国)
  final String countryCode = "66";

  String get countryCodeShow => "+" + countryCode;

  // 将参数处理成枚举值
  late BusinessTypeEnum _businessType;

  late Future<Order?> order;
  late Future<Recharge?> rechargeOrder;
  late String encodedOrderId;
  late String qrCodeImg;

  GlobalKey _repaintKey = GlobalKey();

  /// 倒计时格式
  static Widget counterBuilder(BuildContext context, int count) {
    return Text(
      count.counterMinuteFormatted,
      style: TextStyle(
        fontSize: 22.customFit,
        color: AppColors.primaryYellow,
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
                onFinished: () async {
                  toastInfo(S.current.payTimeout);
                  bool rs = await makeRechargeFail();
                  EventTrackerWallet.rechargeFail();
                  setState(() {
                    stage = 4;
                  });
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
                  doCheck();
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
          context.hideLoading();
          NavigatorUtils.replaceRoute(
              context, PayResultPageRoute(rechargeInfo: ret));
        } else if (ret?.orderStatus == OrderStatusEnum.failed.statusCode) {
          EventTrackerWallet.rechargeFail();
          checkStatusTimer?.cancel();
          setState(() {
            stage = 4;
          });
          context.hideLoading();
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

  @override
  initState() {
    super.initState();

    _businessType =
        BusinessTypeEnumExtension.getEnumByCode(widget.businessType);

    amount = widget.money!.toString();
    fee = widget.fee!;
    if (Platform.isAndroid) {
      WebView.platform = SurfaceAndroidWebView();
    }

    // 初始化对应的数据对象
    // if (_businessType == BusinessTypeEnum.buy ||
    //     _businessType == BusinessTypeEnum.buyDqf) {
    //   order = getOrderInfo(encodedOrderId);
    // } else if (_businessType == BusinessTypeEnum.recharge) {
    //   //
    //   recharge = getRechargeInfo(encodedOrderId);
    // }
    // checkStatusTimer ??= Timer.periodic(const Duration(seconds: 5), (timer) {
    //   doCheck();
    // });
  }

  void execJavascript(String js, BuildContext context) async {
    _controller.future.then((controller) async {
      String? ret = "";
      try {
        ret = await controller.runJavascriptReturningResult(js);
        Log.d(ret);
      } catch (e) {
        Log.d(e);
      }
      String st = ret.toString();
      if (js == stepResultSuccessJS || js == stepResultFailJS) {
        if (st.toIntOr(-1) >= 0) {
          /// 支付成功，主动告知订单成功，后端进行订单查询并设置状态
          bool rs = await noticeRechargePaid();
          checkStatusTimer ??=
              Timer.periodic(const Duration(seconds: 10), (timer) {
            doCheck();
          });
        } else {
          bool rs = await makeRechargeFail();
          EventTrackerWallet.rechargeFail();
          setState(() {
            stage = 4;
          });
          context.hideLoading();
        }
      } else if (js == stepFiveJS) {
        if (st.isNotEmpty && st != "null") {
          setState(() {
            otpRef = st.replaceAll("\"", "");
          });
        } else {
          bool rs = await makeRechargeFail();
          EventTrackerWallet.rechargeFail();
          setState(() {
            stage = 4;
          });
          context.hideLoading();
        }
      }
    });
  }

  void execJavascriptAfterCreated(String js, BuildContext context) async {
    String? ret =
        await webViewController.runJavascriptReturningResult(js).then((value) {
      Log.d(value);
      return null;
    });
  }

  @override
  void dispose() {
    checkStatusTimer?.cancel();
    super.dispose();
  }

  ///  stage1 输入手机号界面
  Widget buildPhoneNumberWidget(BuildContext context) {
    return Column(children: [
      Container(
        width: 70,
        margin: const EdgeInsets.only(top: 20),
        child: ClipRRect(
            borderRadius: BorderRadius.circular(10), //圆角度数
            child: Image(
              image: Assets.images.trueMoney.toImageProvider,
            )),
      ),
      // 提示
      Container(
        margin: const EdgeInsets.only(top: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(S.current.pleaseInputPhoneNumber,
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: AppColors.color666, fontSize: 22.customFit)),
          ],
        ),
      ),
      Container(
        height: 42,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(2),
          color: AppColors.colorF8,
        ),
        child: Row(
          children: <Widget>[
            SizedBox(
              width: 53,
              child: Center(
                child: Text(
                  countryCodeShow,
                  style: TextStyle(color: AppColors.color333, fontSize: 13),
                ),
              ),
            ),
            Container(
              width: 0.5,
              height: 10,
              decoration: BoxDecoration(
                color: AppColors.fromHex('#B0B1B4'),
              ),
            ),
            Expanded(
                child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 5),
              child: TextField(
                style: TextStyle(
                  color: AppColors.color333,
                  fontSize: 13,
                  decoration: TextDecoration.none,
                  fontWeight: fontWeightRegular,
                ),
                decoration: InputDecoration(
                    isCollapsed: true,
                    contentPadding: EdgeInsets.symmetric(vertical: 10),
                    hintText: S.current.pleaseInputPhoneNumber,
                    hintStyle: const TextStyle(
                      color: AppColors.color999,
                    ),
                    border: InputBorder.none),
                cursorColor: AppColors.primaryYellow,
                keyboardType: TextInputType.number,
                textInputAction: null,
                onSubmitted: (text) {
                  //回车按钮
                  // setState(() {
                  //   if (widget.onSubmitted != null) {
                  //     widget.onSubmitted!(text);
                  //   }
                  // });
                },
                maxLines: 1,
                inputFormatters: [LengthLimitingTextInputFormatter(10)],
                onChanged: (textValue) {
                  setState(() {
                    legalPhoneInput = textValue.isNotEmpty &&
                        textValue.length >= 10; // 泰国手机号10位
                  });
                },
                controller: _phoneEditingController,
                focusNode: null,
              ),
            ))
          ],
        ),
      ),
      Gaps.vGap20,
      BtnCustomWidget(
        title: S.current.confirmPhoneNumber,
        titleColor: AppColors.colorFFF,
        titleSize: 14,
        minHeight: 40,
        onPressed: legalPhoneInput ? submitPhone : null,
      ),
    ]);
  }

  ///  stage2 输入OTP界面
  Widget buildOTPWidget(BuildContext context) {
    return Column(children: [
      Container(
        width: 70,
        margin: const EdgeInsets.only(top: 20),
        child: ClipRRect(
            borderRadius: BorderRadius.circular(10), //圆角度数
            child: Image(
              image: Assets.images.trueMoney.toImageProvider,
            )),
      ),

      // 提示
      Container(
        margin: const EdgeInsets.only(top: 20, bottom: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("ture money OTP (REF:" + otpRef + ")",
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: AppColors.color666, fontSize: 22.customFit)),
          ],
        ),
      ),

      Container(
        height: 42,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(2),
          color: AppColors.colorF8,
        ),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 5),
                child: TextField(
                  style: TextStyle(
                    color: AppColors.color333,
                    fontSize: 13,
                    decoration: TextDecoration.none,
                    fontWeight: fontWeightRegular,
                  ),
                  decoration: InputDecoration(
                      isCollapsed: true,
                      contentPadding: EdgeInsets.symmetric(vertical: 10),
                      hintText: S.current.pleaseInputVerificationCode,
                      hintStyle: const TextStyle(
                        color: AppColors.color999,
                      ),
                      border: InputBorder.none),
                  cursorColor: AppColors.primaryYellow,
                  keyboardType: TextInputType.number,
                  textInputAction: null,
                  onSubmitted: (text) {
                    //回车按钮
                    // setState(() {
                    //   if (widget.onSubmitted != null) {
                    //     widget.onSubmitted!(text);
                    //   }
                    // });
                  },
                  maxLines: 1,
                  inputFormatters: [LengthLimitingTextInputFormatter(6)],
                  onChanged: (textValue) {
                    setState(() {
                      legalOTPInput =
                          textValue.isNotEmpty && textValue.length == 6; // 6位数
                    });
                  },
                  controller: _otpEditingController,
                  focusNode: null,
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.only(right: 10),
              child: VerificationCodeTimerWidget(
                keyCounter: "sendOtpCode",
                callbackMethod: sendOTP,
              ),
            )
          ],
        ),
      ),
      Gaps.vGap20,
      BtnCustomWidget(
        title: S.current.confirmVerificationCode,
        titleColor: AppColors.colorFFF,
        titleSize: 14,
        minHeight: 40,
        onPressed: legalOTPInput ? submitOTP : null,
      ),
    ]);
  }

  ///  stage4 支付失败界面
  Widget buildOTPFailedWidget(BuildContext context) {
    return Column(children: [
      Container(
        width: 70,
        margin: const EdgeInsets.only(top: 50),
        child: ClipRRect(
            borderRadius: BorderRadius.circular(10), //圆角度数
            child: Image(
              image: Assets.images.trueMoney.toImageProvider,
            )),
      ),
      Container(
        width: 100,
        margin: const EdgeInsets.only(top: 20),
        child: ClipRRect(
            borderRadius: BorderRadius.circular(100), //圆角度数
            child: Container(
              padding: EdgeInsets.all(20),
              width: 100,
              height: 100,
              color: Colors.red,
              child: IconFont(
                IconNames.icon_close,
                color: "#fff",
                size: 10,
              ),
            )),
      ),

      // 提示
      Container(
        margin: const EdgeInsets.only(top: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(S.current.payFailedPleaseRetry,
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: AppColors.color666, fontSize: 40.customFit)),
          ],
        ),
      ),

      Gaps.vGap20,
      BtnCustomWidget(
          title: S.current.commonBtnTitleBack,
          titleColor: Colors.white,
          borderColor: AppColors.primaryYellow,
          titleSize: 14,
          minHeight: 40,
          onPressed: () {
            NavigatorUtils.goBack(context);
          }),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return MyWrap.myScaffold(
      "True Money",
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
                (stage == 2)
                    ? Container(
                        padding: EdgeInsets.only(top: 5, bottom: 5),
                        alignment: Alignment.center,
                        width: double.infinity,
                        color: AppColors.primaryYellowBg,
                        margin: const EdgeInsets.only(top: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(S.current.leftTimeToPay + "  ",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    color: AppColors.primaryYellow,
                                    fontSize: 22.customFit)),
                            futureCounter(context),
                          ],
                        ))
                    : Container(),
                Container(
                  margin: const EdgeInsets.only(top: 20),
                  child: Text(
                      S.current.totalToPay +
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
                Container(
                    child: stage == 1 ? buildPhoneNumberWidget(context) : null),
                Container(child: stage == 2 ? buildOTPWidget(context) : null),
                Container(
                    child: stage == 4 ? buildOTPFailedWidget(context) : null),
                // 充值平台介绍
                Container(
                    margin: const EdgeInsets.only(top: 10),
                    child: SelectableText(S.current.whatIs + " True money ?",
                        textAlign: TextAlign.center, onTap: () {
                      launchUrlString("https://www.truemoney.com",
                          mode: LaunchMode.externalApplication);
                    },
                        style: const TextStyle(
                            color: AppColors.color666,
                            decoration: TextDecoration.underline))),
                const Spacer(),
                Container(
                  width: 1,
                  height: 1,
                  child: WebView(
                    /// TODO：flutter官方存在bug 待修复后修改
                    // backgroundColor: Colors.transparent,
                    javascriptMode: JavascriptMode.unrestricted,
                    allowsInlineMediaPlayback: true,
                    onWebViewCreated: (WebViewController controller) {
                      if (!mounted) {
                        return;
                      }
                      controller.loadUrl("https://www.cs2go.com", headers: {
                        "User-Agent": WebViewConstants.steamUserAgent
                      });
                      _controller.complete(controller);
                      webViewController = controller;
                    },
                    onProgress: (int progress) {
                      if (!mounted) {
                        return;
                      }
                      setState(() {
                        _progressValue = progress;
                      });
                    },
                    onWebResourceError: (WebResourceError error) {
                      if (!mounted) {
                        return;
                      }

                      /// 忽略cancel类error
                      if (error.errorCode != -999) {
                        toastInfo(S.current.failedToGetPleaseTryAgain);
                        context.hideLoading();
                      }
                    },
                    onPageFinished: (String url) async {
                      if (!mounted) {
                        return;
                      }
                      if (url
                          .startsWith(WebViewConstants.paySolutionEntrance)) {
                        stepOneJSList = [
                          "document.getElementsByName(\"email\")[0].value=\"test2@test.com\"",
                          "document.getElementsByName(\"telno\")[0].value=\"" +
                              _phoneEditingController.text +
                              "\"",
                          "document.getElementsByClassName(\"btn-maxwidth\")[0].click()"
                        ];
                        for (int i = 0; i < stepOneJSList.length; i++) {
                          execJavascript(stepOneJSList[i], context);
                        }
                      } else if (url
                          .startsWith(WebViewConstants.paySolutionMainPage)) {
                        for (int i = 0; i < stepTwoJSList.length; i++) {
                          execJavascript(stepTwoJSList[i], context);
                        }
                      } else if (url.startsWith(
                          WebViewConstants.paySolutionTrueMoneyOTP)) {
                        execJavascript(stepFiveJS, context);
                        recharge = getRechargeInfo(encodedOrderId);
                        recharge.then((value) => setState(() {
                              fee = Decimal.parse(value!.fee.toString());
                            }));
                        setState(() {
                          EventTrackerWallet.showTureMoneyOtpInput();
                          stage = 2;
                        });
                        context.hideLoading();
                        // execJavascript(stepThreeJS, context);
                      } else if (url.contains(
                          WebViewConstants.paySolutionTrueMoneyResult)) {
                        execJavascript(stepResultSuccessJS, context);
                      }
                    },
                    debuggingEnabled: true,
                    javascriptChannels: {
                      JavascriptChannel(
                          name: 'invoke',
                          onMessageReceived: (JavascriptMessage message) {})
                    },
                  ),
                ),
              ])),
            ])),
      )),
    );
  }

  Future<String> doRecharge(
      String amount, int payType, int paymentChannelId) async {
    final api = BaseNetWork.instance.openapi.getAccountApi();
    try {
      Response<PackStr> resp = await api.recharge(
          accountRecharge: AccountRecharge((b) => b
            ..paymentChannelId = paymentChannelId
            ..payType = payType
            ..amount = amount.toDoubleOr(0)));
      if (resp.statusCode == 200 && resp.data!.code == 0) {
        Log.d(resp.data!.data!);
        return resp.data!.data!;
      }
    } catch (e) {
      Log.d(e);
    }
    return "failed";
  }

  /// 提交手机号到paysolution
  Future<void> submitPhone() async {
    context.showLoading();
    String? ret =
        await doRecharge((widget.money! - widget.fee!).toString(), 9, 31);
    Log.info(ret);
    if (ret.isNotEmpty && ret != "failed") {
      detail = ret;
      // 从url中截取订单ID
      detail = ret.replaceAll("https://pay.sn/cs2go/", "").split("/")[1];
      encodedOrderId = detail.split("%2C")[0];
      // webview开始加载，直到stage==2
      String initJs = "window.location.href=\"" + ret + "\"";
      execJavascriptAfterCreated(initJs, context);
    } else {
      toastInfo("error");
      context.hideLoading();
    }
  }

  /// 提交OTP
  Future<void> submitOTP() async {
    // webview开始加载，直到页面出现结果
    context.showLoading();
    stepThreeJS = "document.getElementById(\"otp\").value=\"" +
        _otpEditingController.text +
        "\"";
    execJavascriptAfterCreated(stepThreeJS, context);
    execJavascriptAfterCreated(stepSevenJS, context);
    execJavascriptAfterCreated(stepEightJS, context);
  }

  /// 重新发送OTP码
  Future<bool> sendOTP() async {
    execJavascriptAfterCreated(stepNineJS, context);
    return true;
  }

  Future<bool> makeRechargeFail() async {
    final api = BaseNetWork.instance.openapi.getAccountApi();
    try {
      Response<PackBool> resp = await api.rechargeFail(orderId: encodedOrderId);
      if (resp.statusCode == 200 && resp.data!.code == 0) {
        return resp.data!.data!;
      }
    } catch (e) {
      Log.d(e);
    }
    return false;
  }

  Future<bool> noticeRechargePaid() async {
    final api = BaseNetWork.instance.openapi.getAccountApi();
    try {
      Response<PackBool> resp = await api.rechargeSuccess(detail: detail);
      if (resp.statusCode == 200 && resp.data!.code == 0) {
        return resp.data!.data!;
      }
    } catch (e) {
      Log.d(e);
    }
    return false;
  }
}

// 支付相关的工具方法
import 'dart:io';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/business_type.dart';
import 'package:cs2go_app/extensions/build_context.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/utils/payment_channel.dart';
import 'package:cs2go_app/widgets/bank_card_select.dart';
import 'package:cs2go_app/widgets/modal_bottom_sheet.dart';
import 'package:cs2go_app/widgets/pay_select.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:openapi/openapi.dart';
import 'package:webview_flutter/webview_flutter.dart';

/*
打开购买物品支付页面
context 上下文
amount 价格字符串
OnPay 点击支付按钮的回调
businessType:业务场景 1-充值 2-提现 3-购买 4-售卖 5-求购 6-dqf订单
clientType:客户端类型 1-pc web 2-h5 web 3-ios app 4-android app 5-api
payChannels: 业务支持的支付方式
 */
Future<void> openPaySelectView({
  required BuildContext context,
  required String amount,
  required BusinessTypeEnum businessType,
  required PaySelectionOnPay onPay,
  List<PayChannel>? payChannels,
}) async {
  /// 获取可用的支付渠道
  int clientType = Platform.isAndroid ? 4 : (Platform.isIOS ? 3 : 2);
  List<PaymentChannelInfo> paymentChannels = [];
  context.showLoading();
  try {
    Response<PackListAppModelsSchemasPaymentChannelPaymentChannelInfo>
        paymentResp = await BaseNetWork.instance.openapi
            .getPaymentChannelApi()
            .paymentChannelAvailableList(
              amount: amount,
              clientType: clientType,
              businessType: businessType.typeCode,
              channelSources: payChannels == null || payChannels.isEmpty
                  ? null
                  : payChannels.asParameter,
            );
    context.hideLoading();
    if (paymentResp.data!.code == 0) {
      paymentChannels = paymentResp.data!.data!.toList();
    } else {
      toastInfo(S.current.placeholderNoDataMsg);
      return;
    }
    await ModalBottomSheet<void>(
      builder: (BuildContext context) {
        return PaySelection(
            amount: amount,
            onPay: onPay,
            businessType: businessType,
            channels: paymentChannels);
      },
      height: 400,
    ).present(context);
    // showMaterialModalBottomSheet(
    //   context: context,
    //   elevation: 400,
    //   expand: false,
    //   shape: const RoundedRectangleBorder(
    //     borderRadius: BorderRadius.all(Radius.circular(6.0)),
    //   ),
    //   builder: (context) => SizedBox(
    //     height: defaultPaySelectionHeight,
    //     child: PaySelection(
    //         amount: amount,
    //         onPay: onPay,
    //         businessType: businessType,
    //         channels: paymentChannels),
    //   ),
    // );
  } catch (e) {
    context.hideLoading();
    toastInfo(e.asErrorString());
  }
}

/*
打开选择银行卡页面
context 上下文
onConfirm 点击确认按钮的回调
 */
Future<void> openBankCardSelectView(
    {required BuildContext context,
    required void Function(int index) onConfirm}) async {
  /// 由于需要显示用户绑定的银行卡所属银行信息，在此处即获取所有可选银行
  context.showLoading();
  List<Bank> bankList = [];
  try {
    final api = BaseNetWork.instance.openapi.getAccountApi();

    Response<PackListAbcBank> resp = await api.bankList(status: 2);
    context.hideLoading();
    if (resp.statusCode == 200 && resp.data != null) {
      bankList = resp.data!.data!.toList();
    } else {
      toastInfo(S.current.networkError);
      return;
    }

    /// 固定排列：0-当前账号绑定的银行卡 1-选择新的银行卡
    await ModalBottomSheet<void>(
      builder: (BuildContext context) {
        return SizedBox(
          height: defaultPaySelectionHeight,
          child: BankCardSelection(bankList: bankList, onConfirm: onConfirm),
        );
      },
      height: 400,
    ).present(context);
  } catch (e) {
    context.hideLoading();
    toastInfo(e.asErrorString());
  }
}

/// 支付相关工具函数
abstract class PaymentUtils {
  /// 生成pay solution - prompt pay 的cookies，每次都重新生成
  static List<WebViewCookie> getPaySolutionPromptPayCookies() {
    List<WebViewCookie> c = [];
    // WebViewCookie tc = WebViewCookie(
    //     name: a["name"].toString(),
    //     value: a["value"].toString(),
    //     domain: a["domain"].toString());
    // c.add(tc);
    // toastInfo("获取 cookies是否成功，cookies长度:"+(c.length.toString()));
    return c;
  }
}

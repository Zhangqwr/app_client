// 购买相关的工具方法

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/utils/extension_context_loading.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/pay_select.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/cupertino.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:openapi/openapi.dart';

// 支付类型文本字典
String getPayTypeText(int type) {
  List<String> payTypeTexts = [
    S.current.balancePay,
    S.current.aliPay,
    S.current.wechatPay,
    S.current.applePay,
    "Prompt Pay",
    S.current.bankAgent,
    S.current.unknownWay,
    S.current.unknownWay,
    S.current.unknownWay,
    S.current.unknownWay,
  ];
  return payTypeTexts[type];
}

/// 发送报价事务
startSendTradeOfferTransaction(
  BuildContext context, {
  required String orderId,
  VoidCallback? onFail,
  VoidCallback? onSuccess,
}) async {
  context.showLoading();
  try {
    final resp = await BaseNetWork.instance.openapi.getMarketApi().confirmTrade(
          confirmTrade: ConfirmTrade((b) => b..orderId = orderId),
        );
    if (resp.data!.code != 0) {
      context.hideLoading();

      /// 特殊错误条件校验
      final checker = RequirementChecker.only(
        items: [
          RequirementItem.account,
          RequirementItem.buy,
          RequirementItem.steamCookie,
          RequirementItem.tradeOfferBuffer,
        ],
      );

      final processor = await checker.check(response: resp);
      if (processor != null) {
        processor.process(context);
        return;
      }
      onFail?.call();
      return;
    }

    bool needSendTradeOffer = resp.data!.data!.offerSentType == 2;
    if (needSendTradeOffer) {
      final response = await BaseNetWork.instance.openapi
          .getTradeOfferApi()
          .tradeOfferRequestByOrder(orderId: orderId, clientType: 2);
      if (response.data!.code != 0) {
        context.hideLoading();
        onFail?.call();
        return;
      }
      PackTradeOfferRequest? tradeOfferRequest = response.data;
      if (null != tradeOfferRequest && null != tradeOfferRequest.data) {
        List<String> orderIds = orderId.split(",");
        bool rs = await SteamUtils.sendSteamTradeOfferByRequest(
            orderIds, 1, tradeOfferRequest.data!);
        context.hideLoading();
        if (rs) {
          onSuccess?.call();
        } else {
          onFail?.call();
        }
      }
    } else {
      context.hideLoading();
      onSuccess?.call();
    }
  } catch (e) {
    context.hideLoading();
    toastInfo(e.asErrorString());
  }
}

/*
打开购买物品支付页面
context 上下文
amount 价格字符串
OnPay 点击支付按钮的回调
 */
void openPayView(
    {required BuildContext context,
    required String amount,
    required int businessType,
    required void Function(int payType, String payFunction,
            int paymentChannelId, String currency)
        onPay}) {
  showMaterialModalBottomSheet(
    context: context,
    elevation: 400,
    expand: false,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(6.0)),
    ),
    builder: (context) => SizedBox(
      height: defaultPaySelectionHeight,
      child: PaySelection(
        channels: const [],
        amount: amount,
        businessType: businessType,
        onPay: onPay,
      ),
    ),
  );
}

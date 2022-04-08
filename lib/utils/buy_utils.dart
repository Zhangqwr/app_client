// 购买相关的工具方法

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/dialogs/pay_fail_dialog.dart';
import 'package:cs2go_app/dialogs/pay_success_dialog.dart';
import 'package:cs2go_app/dialogs/send_trade_offer_success_dialog.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/order/list/buy_order_page.dart';
import 'package:cs2go_app/utils/extension_context_loading.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/pay_select.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:openapi/openapi.dart';

/// 点击购买后执行的事务
startBuyTransaction(BuildContext context,
    {required String amount, required String appAsset}) async {
  /// 校验本地购买条件
  final checker = RequirementChecker.only(items: [
    RequirementItem.login,
    RequirementItem.account,
    RequirementItem.buy,
  ]);
  if (checker.isHeavy()) {
    context.showLoading();
  }

  final processor = await checker.check();

  if (checker.isHeavy()) {
    context.hideLoading();
  }

  if (processor != null) {
    processor.process(context);
    return;
  }

  /// ⚠️显示选择支付弹窗
  openPayView(
    context: context,
    amount: amount,
    onPay: (String payType) async {
      if (payType == "balance") {
        final checker = BalanceChecker(required: amount.toDoubleOr(0));
        final matched = await checker.match();
        if (matched) {
          checker.process(context);
          return;
        }
      }

      /// 关闭支付弹窗
      Navigator.pop(context, false);

      /// ⚠️使用选择的支付方式发起支付
      context.showLoading();
      try {
        int payTypeArg = 0;
        if (payType == "wechat") {
          payTypeArg = 1;
        }
        if (payType == "alipay") {
          payTypeArg = 2;
        }
        final AppAssetBuyIn appAssetBuyIn = AppAssetBuyIn(
          (b) => b
            ..payType = payTypeArg
            ..appAsset = appAsset,
        );
        Response<PackStr> buyResp = await BaseNetWork.instance.openapi
            .getMarketApi()
            .buy(appAssetBuyIn: appAssetBuyIn);
        context.hideLoading();

        /// 校验特殊错误类型
        final checker = RequirementChecker.only(
          items: [
            RequirementItem.account,
            RequirementItem.buy,
            RequirementItem.balance,
            RequirementItem.marketNotExist,
            RequirementItem.steamCookie,
            RequirementItem.inventoryBuffer,
            RequirementItem.orderCountBuffer,
            RequirementItem.tradeOfferBuffer,
            RequirementItem.waitingPayBuffer,
          ],
        );
        final processor = await checker.check(response: buyResp);
        if (processor != null) {
          processor.process(context);
          return;
        }

        if (buyResp.data!.code != 0) {
          /// 错误弹窗
          presentBuyFailDialog(
            context,
            title: '购买失败',
            onConfirm: () {
              /// 关闭当前弹窗
              AppDialog.dismissOf(context);
              context.router.replaceNamed(BuyOrderPage.routeName);
            },
            onCancel: () {
              /// 关闭当前弹窗
              AppDialog.dismissOf(context);

              /// 返回上级页面
              Navigator.pop(context, false);
            },
          );
          return;
        }

        /// 支付成功，提示发送报价
        presentPaySuccessDialog(
          context,
          onConfirm: () async {
            AppDialog.dismissOf(context);

            /// 开始报价事务
            startSendTradeOfferTransaction(
              context,
              orderId: buyResp.data!.data!,
              onFail: () {
                /// 错误弹窗
                presentBuyFailDialog(
                  context,
                  onConfirm: () {
                    /// 关闭当前弹窗
                    AppDialog.dismissOf(context);
                    // context.router.replaceNamed(BuyOrderPage.routeName);
                    context.router.pop();
                  },
                  onCancel: () {
                    /// 关闭当前弹窗
                    AppDialog.dismissOf(context);
                    context.router.pop();
                  },
                );
              },
              onSuccess: () {
                /// 正确弹窗
                presentSendOfferSuccessDialog(
                  context,
                  onConfirm: () {
                    /// 关闭当前弹窗
                    AppDialog.dismissOf(context);
                    context.router.replaceNamed(BuyOrderPage.routeName);
                  },
                  onCancel: () {
                    /// 关闭当前弹窗
                    AppDialog.dismissOf(context);
                    context.router.pop();
                  },
                );
              },
            );
          },
        );
      } catch (e) {
        toastInfo(e.asErrorString());
        context.hideLoading();
      }
    },
  );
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
      context.hideLoading();
      processor.process(context);
      return;
    }

    if (resp.data!.code != 0) {
      context.hideLoading();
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
    required void Function(String payType) onPay}) {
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
        amount: amount,
        onPay: onPay,
      ),
    ),
  );
}

/*
购买商品
strPayType 支付类型
market_id 物品id
@return PackStr? 已经处理的错误情况
 */
Future<PackStr?> buyMarket(
  BuildContext context, {
  required String payType,
  required String appAsset
}) async {
  final api = BaseNetWork.instance.openapi.getMarketApi();
  int payTypeArg = 0;
  if (payType == "wechat") {
    payTypeArg = 1;
  }
  if (payType == "alipay") {
    payTypeArg = 2;
  }
  final AppAssetBuyIn appAssetBuyIn = AppAssetBuyIn(
    (b) => b
      ..payType = payTypeArg
      ..appAsset = appAsset
  );
  context.showLoading();
  try {
    Response<PackStr> resp = await api.buy(appAssetBuyIn: appAssetBuyIn);
    context.hideLoading();

    /// TODO: 条件校验
    if (resp.data!.code != 0) {
      toastInfo(resp.data!.msg ?? S.current.unknownError);
      return resp.data;
    }

    return resp.data;
  } catch (e) {
    toastInfo(e.asErrorString());
    return null;
  }
}

Future<PackConfirmTradeResponse> sendTradeOffer(BuildContext context,
    {required String orderId}) async {
  final resp = await BaseNetWork.instance.openapi.getMarketApi().confirmTrade(
        confirmTrade: ConfirmTrade((b) => b..orderId = orderId),
      );

  final checker = RequirementChecker.only(items: [
    RequirementItem.buy,
    RequirementItem.steamCookie,
  ]);
  final processor = await checker.check(response: resp);
  if (processor != null) {
    processor.process(context);
    return PackConfirmTradeResponse((i) {
      i.data = ConfirmTradeResponse((b) => b..success = false).toBuilder();
      i.code = resp.statusCode;
      i.msg = resp.statusMessage ?? S.current.unknownError;
    });
  }
  return resp.data!;
}

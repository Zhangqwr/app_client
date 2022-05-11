// 购买相关的工具方法

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/dialogs/pay_fail_dialog.dart';
import 'package:cs2go_app/dialogs/pay_success_dialog.dart';
import 'package:cs2go_app/dialogs/send_trade_offer_success_dialog.dart';
import 'package:cs2go_app/events/buy_success_event.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/order/list/buy_order_page.dart';
import 'package:cs2go_app/pages/order/order_service.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/extension_context_loading.dart';
import 'package:cs2go_app/utils/payment_utils.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:cs2go_app/widgets/pay_select.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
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

/// 点击购买后执行的事务
startBuyTransaction(BuildContext context,
    {required String amount,
    required String appAsset,
    required PageNameEnum pageName}) async {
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

  // 调起支付弹窗打点
  EventTrackerBuy.payPanelShow(pageName, amount.toDoubleOr(0));

  /// ⚠️显示选择支付弹窗
  openPaySelectView(
      context: context,
      amount: amount,
      businessType: 2,
      onPay: (int payType, String payFunction, int paymentChannelId,
          String currency) async {
        // 确认支付打点
        EventTrackerBuy.payPanelConfirm(
            pageName, payFunction, amount.toDoubleOr(0));
        try {
          if (payFunction == "callBalancePay") {
            final balanceChecker =
                BalanceChecker(required: amount.toDoubleOr(0));
            final matched = await balanceChecker.match();
            if (matched) {
              final ret = await balanceChecker.process(context);
              if (ret is DialogPopValueNavigate) {
                EventTrackerBuy.payPanelRecharge(pageName);
                context.router.pushNamed(RouteName.myWallet);
              }
              return;
            }
          }

          /// 关闭支付弹窗
          Navigator.pop(context, false);

          /// ⚠️使用选择的支付方式发起支付
          context.showLoading();

          final AppAssetBuyIn appAssetBuyIn = AppAssetBuyIn(
            (b) => b
              ..payType = payType
              ..appAsset = appAsset,
          );
          Response<PackStr> buyResp = await BaseNetWork.instance.openapi
              .getMarketApi()
              .buy(appAssetBuyIn: appAssetBuyIn);
          context.hideLoading();

          /// TODO: 非余额支付流程

          if (buyResp.data!.code != 0) {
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
                RequirementItem.steamTradable,
              ],
            );
            final processor = await checker.check(response: buyResp);
            if (processor != null) {
              processor.process(context);
              return;
            }

            /// 其他错误默认弹窗
            presentBuyFailDialog(
              context,
              onConfirm: () {
                /// 关闭当前弹窗
                AppDialog.dismiss(context);
              },
            );
            return;
          }
          eventBusUtil.emit(BuySuccessEvent(
              appAsset: appAsset, orderId: buyResp.data!.data!));

          /// 支付成功，提示发送报价
          presentPaySuccessDialog(
            context,
            onConfirm: () async {
              AppDialog.dismiss(context);
              context.showLoading();
              try {
                final orderId = buyResp.data!.data!;
                final sender =
                    await OrderService.getOrderTradeOfferSender(orderId);

                /// 需要客户端报价的，走报价流程
                if (sender == OrderTradeOfferSender.client) {
                  final metaData =
                      await OrderService.prepareSendingTradeOffer(orderId);
                  final success =
                      await OrderService.sendOrderTradeOffer(orderId, metaData);
                  if (!success) {
                    throw false;
                  }
                }
                context.hideLoading();
                presentSendOfferSuccessDialog(
                  context,
                  onConfirm: () {
                    /// 关闭当前弹窗
                    AppDialog.dismiss(context);
                    context.router.replaceNamed(BuyOrderPage.routeName);
                  },
                  onCancel: () {
                    /// 关闭当前弹窗
                    AppDialog.dismiss(context);
                    context.router.pop();
                  },
                );
              } on Response<dynamic> catch (resp) {
                context.hideLoading();

                /// 特殊错误条件校验
                final checker = RequirementChecker.only(
                  items: [
                    RequirementItem.account,
                    RequirementItem.buy,
                    RequirementItem.steamCookie,
                    RequirementItem.tradeOfferBuffer,
                    RequirementItem.steamTradable,
                  ],
                );
                final anyChecker = await checker.check(response: resp);
                if (anyChecker != null) {
                  anyChecker.process(context);
                  return;
                }
                toastInfo(resp.data!.msg.toString());
              } catch (e) {
                context.hideLoading();

                /// 错误弹窗
                presentBuyFailDialog(
                  context,
                  onConfirm: () {
                    /// 关闭当前弹窗
                    AppDialog.dismiss(context);
                    // context.router.replaceNamed(BuyOrderPage.routeName);
                    context.router.pop();
                  },
                );
              }
            },
          );
        } catch (e) {
          context.hideLoading();
          toastInfo(e.asErrorString());
        }
      });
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
        onPay: onPay,
      ),
    ),
  );
}

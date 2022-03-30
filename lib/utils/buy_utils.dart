// 购买相关的工具方法

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/dialogs/pay_fail_dialog.dart';
import 'package:cs2go_app/dialogs/pay_success_dialog.dart';
import 'package:cs2go_app/dialogs/send_trade_offer_success_dialog.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/order/list/buy_order_page.dart';
import 'package:cs2go_app/utils/extension_context_loading.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/pay_select.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:openapi/openapi.dart';

/// 点击购买后执行的事务
startBuyTransaction(BuildContext context,
    {required String amount, required int marketId}) async {
  /// 校验本地购买条件
  final checker = RequirementChecker.only(items: [
    RequirementItem.login,
    RequirementItem.account,
    RequirementItem.buy,
  ]).prepare();
  if (checker.isHeavy) {
    context.showLoading();
  }

  final processor = await checker.check();

  if (checker.isHeavy) {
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
        final MarketBuyIn marketBuyIn = MarketBuyIn(
          (b) => b
            ..payType = payTypeArg
            ..marketId = marketId,
        );
        Response<PackStr> buyResp =
            await getOpenapi().getMarketApi().buy(marketBuyIn: marketBuyIn);
        context.hideLoading();
        if (!buyResp.isSuccess) {
          toastInfo(buyResp.statusMessage ?? S.current.unknownError);
          return;
        }

        /// 校验特殊错误类型
        final checker = RequirementChecker.only(
          items: [
            RequirementItem.account,
            RequirementItem.buy,
            RequirementItem.steamCookie,
            RequirementItem.inventoryBuffer,
            RequirementItem.orderCountBuffer,
            RequirementItem.tradeOfferBuffer,
            RequirementItem.waitingPayBuffer,
          ],
        ).prepare();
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
              Navigator.of(context).pop();
              context.router.replaceNamed(BuyOrderPage.routeName);
            },
            onCancel: () {
              /// 关闭当前弹窗
              Navigator.of(context).pop();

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
            /// 关闭支付成功提示
            Navigator.pop(context, false);

            /// ⚠️发送报价
            context.showLoading();
            try {
              final resp = await getOpenapi().getMarketApi().confirmTrade(
                    confirmTrade:
                        ConfirmTrade((b) => b..orderId = buyResp.data!.data!),
                  );
              bool needSendTradeOffer = resp.data!.data!.offerSentType == 2;
              if (needSendTradeOffer) {
                final response = await getOpenapi()
                    .getTradeOfferApi()
                    .tradeOfferRequestByOrder(
                        orderId: buyResp.data!.data!, clientType: 2);
                if (!response.isSuccess) {
                  context.hideLoading();
                  toastInfo(response.statusMessage ?? S.current.unknownError);
                  return;
                }
                if (response.data!.code != 0) {
                  context.hideLoading();

                  /// 错误弹窗
                  presentBuyFailDialog(
                    context,
                    onConfirm: () {
                      /// 关闭当前弹窗
                      Navigator.of(context).pop();
                      context.router.replaceNamed(BuyOrderPage.routeName);
                    },
                    onCancel: () {
                      /// 关闭当前弹窗
                      Navigator.of(context).pop();

                      /// 返回上级页面
                      Navigator.pop(context, false);
                    },
                  );
                  return;
                }
                PackTradeOfferRequest? tradeOfferRequest = response.data;
                if (null != tradeOfferRequest &&
                    null != tradeOfferRequest.data) {
                  List<String> orderIds = buyResp.data!.data!.split(",");
                  bool rs = await SteamUtils.sendSteamTradeOfferByRequest(
                      orderIds,1, tradeOfferRequest.data!);
                  context.hideLoading();
                  if (rs) {
                    /// 正确弹窗
                    presentSendOfferSuccessDialog(
                      context,
                      onConfirm: () {
                        /// 关闭当前弹窗
                        Navigator.of(context).pop();
                        context.router.replaceNamed(BuyOrderPage.routeName);
                      },
                      onCancel: () {
                        /// 关闭当前弹窗
                        Navigator.of(context).pop();

                        /// 返回上级页面
                        Navigator.pop(context, false);
                      },
                    );
                  }
                }
              } else {
                context.hideLoading();
                if (!resp.isSuccess) {
                  toastInfo(resp.statusMessage ?? S.current.unknownError);
                  return;
                }

                /// 特殊错误条件校验
                final checker = RequirementChecker.only(
                  items: [
                    RequirementItem.account,
                    RequirementItem.buy,
                    RequirementItem.steamCookie,
                    RequirementItem.tradeOfferBuffer,
                  ],
                ).prepare();

                final processor = await checker.check(response: resp);
                if (processor != null) {
                  processor.process(context);
                  return;
                }

                if (resp.data!.code != 0) {
                  /// 错误弹窗
                  presentBuyFailDialog(
                    context,
                    onConfirm: () {
                      /// 关闭当前弹窗
                      Navigator.of(context).pop();
                      context.router.replaceNamed(BuyOrderPage.routeName);
                    },
                    onCancel: () {
                      /// 关闭当前弹窗
                      Navigator.of(context).pop();

                      /// 返回上级页面
                      Navigator.pop(context, false);
                    },
                  );
                  return;
                }

                /// 正确弹窗
                presentSendOfferSuccessDialog(
                  context,
                  onConfirm: () {
                    /// 关闭当前弹窗
                    Navigator.of(context).pop();
                    context.router.replaceNamed(BuyOrderPage.routeName);
                  },
                  onCancel: () {
                    /// 关闭当前弹窗
                    Navigator.of(context).pop();

                    /// 返回上级页面
                    Navigator.pop(context, false);
                  },
                );
              }
            } catch (_) {
              context.hideLoading();
            }
          },
        );
      } catch (_) {
        context.hideLoading();
      }
    },
  );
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
  required int marketId,
}) async {
  final api = getOpenapi().getMarketApi();
  int payTypeArg = 0;
  if (payType == "wechat") {
    payTypeArg = 1;
  }
  if (payType == "alipay") {
    payTypeArg = 2;
  }
  final MarketBuyIn marketBuyIn = MarketBuyIn(
    (b) => b
      ..payType = payTypeArg
      ..marketId = marketId,
  );
  context.showLoading();
  try {
    Response<PackStr> resp = await api.buy(marketBuyIn: marketBuyIn);
    context.hideLoading();
    if (!resp.isSuccess) {
      toastInfo(resp.statusMessage ?? S.current.unknownError);
      return null;
    }
    final checker = RequirementChecker.only(items: []).prepare();
    final processor = await checker.check(response: resp);
    if (processor != null) {
      processor.process(context);
      return null;
    }

    if (resp.data!.code != 0) {
      toastInfo(resp.data!.msg ?? S.current.unknownError);
      return resp.data;
    }

    return resp.data;
  } catch (e) {
    toastInfo(e.toString());
    return null;
  }
}

Future<PackConfirmTradeResponse> sendTradeOffer(BuildContext context,
    {required String orderId}) async {
  final resp = await getOpenapi().getMarketApi().confirmTrade(
        confirmTrade: ConfirmTrade((b) => b..orderId = orderId),
      );

  if (!resp.isSuccess) {
    return PackConfirmTradeResponse((i) {
      i.data = ConfirmTradeResponse((b) => b..success = false).toBuilder();
      i.code = resp.statusCode;
      i.msg = resp.statusMessage ?? S.current.unknownError;
    });
  }

  final checker = RequirementChecker.only(items: [
    RequirementItem.buy,
    RequirementItem.steamCookie,
  ]).prepare();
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

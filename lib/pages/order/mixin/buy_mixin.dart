import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/dialogs/dqf_buy_success_dialog.dart';
import 'package:cs2go_app/dialogs/failed_require_try_dialog.dart';
import 'package:cs2go_app/dialogs/pay_fail_dialog.dart';
import 'package:cs2go_app/dialogs/pay_success_dialog.dart';
import 'package:cs2go_app/dialogs/send_trade_offer_success_dialog.dart';
import 'package:cs2go_app/events/buy_success_event.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/browser/invisible_paysolution_webview_page.dart';
import 'package:cs2go_app/pages/order/list/buy_order_page.dart';
import 'package:cs2go_app/pages/order/order_service.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/extension_context_loading.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/tool/event_tracker_context.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:cs2go_app/widgets/modal_bottom_sheet.dart';
import 'package:cs2go_app/widgets/pay_select.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:ffcache/ffcache.dart';

mixin BuyMixin<T extends StatefulWidget> on State<T> {
  BuildContext? _contextOfReadProvider;

  /// 属于State.context的子级。目前用于获取Provider中的数据。
  /// State中build方法中的context可能不在Provider的子集，造成无法获取Provider数据。
  updateEventTrackerUsedContext(BuildContext context) {
    _contextOfReadProvider = context;
  }

  /// 购买DQF物品
  buyDQFMarket(String marketHashName, double price, String currency) async {
    /// 购买权限
    final haveBuyPermission = await _checkIfHaveBuyPermission();
    if (!haveBuyPermission) {
      context.hideLoading();
      return;
    }

    /// 支付方式
    final payArgs = await _choosePayment(price.toString(), 6);
    if (payArgs == null) {
      context.hideLoading();
      return;
    }

    /// 若为余额支付，检查余额是否充足
    if (payArgs.function == "callBalancePay") {
      final balanceEnough = await _checkIfBalanceEnough(payArgs, price);
      if (!balanceEnough) {
        context.hideLoading();
        return;
      }
    }

    /// 创建订单
    final ret = await _createDQFOrder(marketHashName, price, payArgs.channelId);
    if (ret != null) {
      /// 根据返回的所用支付渠道进行后续操作
      switch (payArgs.function) {
        case "callBalancePay":
          eventBusUtil.emit(BuySuccessEvent(
            isDQF: true,
            marketHashName: marketHashName,
            orderId: ret,
          ));
          await presentDQFBuySuccessDialog(context);
          context.router.pop();
          break;
        case "callAlipay":
          // 打开浏览器
          await launch(
            ret,
            forceSafariVC: false,
            forceWebView: false,
          );
          context.router.pop();
          break;
        case "callApplePay":
          break;
        case "callWechatPay":
          break;
        case "callPaySolution":
          if (ret.isNotEmpty && ret != "failed") {
            // context.showLoading();
            // 打开webview
            Navigator.push(
                context,
                PageRouteBuilder(
                  opaque: false,
                  pageBuilder: (_, __, ___) =>
                      InvisiblePaySolutionWebViewPage(ret),
                )).then((data) async {
              if (data==null || data=="" || data == "failed") {
                context.hideLoading();
                toastInfo(S.current.fail);
                return;
              }

              String qrdata = (data as String?)!.replaceAll("\"", "");
              context.hideLoading();

              /// 显示二维码页面
              NavigatorUtils.push(
                      context,
                      PromptPayPageRoute(
                          qrcode: qrdata,
                          url: ret,
                          currency: currency,
                          businessType: 6))
                  .then((data) async {
                /// 支付成功回调
                if ((data as String).isNotEmpty) {
                  eventBusUtil.emit(BuySuccessEvent(
                    isDQF: true,
                    marketHashName: marketHashName,
                    orderId: data,
                  ));
                  await presentDQFBuySuccessDialog(context);
                }
                context.hideLoading();
              });
            });
          } else {
            toastInfo(S.current.fail);
            context.hideLoading();
          }
          break;
        default:
          toastInfo(S.current.fail);
          context.hideLoading();
          break;
      }
    }
  }

  /// 购买一个商城物品
  buyMarket(
      {
        required String asset,
        required double price,
        required String currency,
        required BuildContext buildContext,
        required Function() onRefresh
      }) async {
    /// 购买权限
    final haveBuyPermission = await _checkIfHaveBuyPermission();

    if (!haveBuyPermission) {
      buildContext.hideLoading();
      return;
    }

    /// 支付方式
    final payArgs = await _choosePayment(price.toString(), 2);
    if (payArgs == null) {
      buildContext.hideLoading();
      return;
    }

    /// 若为余额支付，检查余额是否充足
    if (payArgs.function == "callBalancePay") {
      final balanceEnough = await _checkIfBalanceEnough(payArgs, price);
      if (!balanceEnough) {
        buildContext.hideLoading();
        return;
      }
    }

    /// 创建购买订单
    final ret = await _createOrder(payArgs, asset, payArgs.channelId);
    if (ret != null) {
      /// 根据返回的所用支付渠道进行后续操作
      switch (payArgs.function) {
        case "callBalancePay":
          eventBusUtil.emit(
            BuySuccessEvent(isDQF: false, orderId: ret, appAsset: asset),
          );

          /// 发送报价流程。无论是否需要客户端发送报价，都显示弹窗。
          final success = await sendTradeOfferForOrder(ret);
          if (success) {
            context.router.replaceNamed(BuyOrderPage.routeName);
          }
          break;
        case "callAlipay":
          // 打开浏览器
          await launch(
            ret,
            forceSafariVC: false,
            forceWebView: false,
          );
          context.router.pop();
          break;
        case "callApplePay":
          break;
        case "callWechatPay":
          break;
        case "callPaySolution":
          if (ret.isNotEmpty && ret != "failed") {
            buildContext.showLoading();
            // 打开webview
            await Navigator.push(
                context,
                PageRouteBuilder(
                  opaque: false,
                  pageBuilder: (_, __, ___) =>
                      InvisiblePaySolutionWebViewPage(ret),
                )).then((data) async {
              if (data == "failed") {
                buildContext.hideLoading();
                toastInfo(S.current.fail);
                return;
              }

              String qrdata = (data as String?)!.replaceAll("\"", "");
              String encodedOrderId = ret
                  .replaceAll("https://pay.sn/cs2go/", "")
                  .split("/")[1]
                  .split("%2C")[0];
              final cache = FFCache(name: 'pay_code');
              await cache.init();
              await cache.setStringWithTimeout(encodedOrderId, qrdata, Duration(minutes: 15));
              /// 显示二维码页面
              buildContext.hideLoading();
              NavigatorUtils.push(
                      context,
                      PromptPayPageRoute(
                          qrcode: qrdata,
                          url: ret,
                          currency: currency,
                          businessType: 3))
                  .then((data) async {
                /// 支付成功回调
                buildContext.hideLoading();
                if (data != null && (data as String).isNotEmpty) {
                  eventBusUtil.emit(
                    BuySuccessEvent(
                        isDQF: false, orderId: data, appAsset: asset),
                  );

                  /// 发送报价流程。无论是否需要客户端发送报价，都显示弹窗。
                  final success = await sendTradeOfferForOrder(data);
                  if (success) {
                    context.router.replaceNamed(BuyOrderPage.routeName);
                  }
                }else{
                  onRefresh();
                }
                buildContext.hideLoading();
              });
            });
          } else {
            toastInfo(S.current.fail);
            buildContext.hideLoading();
          }
          break;
        default:
          break;
      }
    }
  }

  /// 发送报价
  /// 返回是否处理成功发起报价。若出错，会进行对应处理
  Future<bool> sendTradeOfferForOrder(String orderId,
      [bool needsConfirmDialog = true]) async {
    /// 提示发送报价
    if (needsConfirmDialog) {
      final send = await presentPaySuccessDialog(context);

      /// 用户选择不发送报价，按成功处理
      if (send == null || send == false) {
        return true;
      }
    }

    /// 开始发送报价流程
    context.showLoading();

    /// 检查是否需要客户端发送
    bool needsSendTradeOffer = false;
    try {
      needsSendTradeOffer =
          await OrderService.getOrderTradeOfferSender(orderId) ==
              OrderTradeOfferSender.client;
    } catch (e) {
      context.hideLoading();

      /// 处理特殊情况
      if (e is Response<dynamic>) {
        final checker = RequirementChecker.only(
          items: [
            RequirementItem.account,
            RequirementItem.steamTradable,
          ],
        );
        final anyChecker = await checker.check(response: e);
        if (anyChecker != null) {
          await anyChecker.process(context);
          return false;
        }
      }

      /// 根据用户选择是否重试（重试？）
      final retry =
          await presentFailedRequireTryDialog(context, e.asErrorString());
      if (retry == true) {
        /// 重试不在提示是否发送报价
        return sendTradeOfferForOrder(orderId, false);
      }

      /// 之前提示了是否重试的弹窗，这里不在提示失败
      return false;
    }

    /// 服务器返回不需要客户端发送报价，直接提示成功
    if (!needsSendTradeOffer) {
      context.hideLoading();
      await _promptSendTradeOfferSuccess();
      return true;
    }

    /// 获取发送报价需要的数据
    TradeOfferRequest? tradeOfferRequest;
    try {
      tradeOfferRequest = await OrderService.prepareSendingTradeOffer(orderId);
    } catch (e) {
      context.hideLoading();
      if (e is Response<dynamic>) {
        final checker = RequirementChecker.only(
          items: [
            RequirementItem.account,
            RequirementItem.buy,
            RequirementItem.steamCookie,
            RequirementItem.tradeOfferBuffer,
            RequirementItem.steamTradable,
          ],
        );
        final anyChecker = await checker.check(response: e);
        if (anyChecker != null) {
          await anyChecker.process(context);
          return false;
        }
      }
      await _promptSendTradeOfferFailed();
      return false;
    }
    // 编译器提示可以不用校验
    // if (tradeOfferRequest == null) {
    //   context.hideLoading();
    //   return _promptSendTradeOfferFailed();
    // }

    /// 开始发送报价
    try {
      final success = await OrderService.sendOrderTradeOffer(
        orderId: orderId,
        metaData: tradeOfferRequest,
        isBuy: true,
      );
      context.hideLoading();
      if (success) {
        await _promptSendTradeOfferSuccess();
        return true;
      }
      await _promptSendTradeOfferFailed();
      return false;
    } catch (e) {
      context.hideLoading();
      await _promptSendTradeOfferFailed();
      return false;
    }
  }

  /// 弹窗发送报价成功的弹窗。
  /// 返回是否已经处理了路由。
  Future<bool> _promptSendTradeOfferSuccess() async {
    await presentSendOfferSuccessDialog(
      context,
      onConfirm: () {
        /// 关闭当前弹窗
        AppDialog.dismiss(context, true);
      },
      onCancel: () {
        /// 关闭当前弹窗
        AppDialog.dismiss(context);
      },
    );

    /// 不处理路由，交给调用者
    return false;
  }

  /// 处理发送报价失败。
  /// 返回是否已经处理了路由。
  Future<bool> _promptSendTradeOfferFailed() async {
    await presentBuyFailDialog(
      context,
      onConfirm: () {
        /// 关闭当前弹窗
        AppDialog.dismiss(context, true);
      },
    );

    /// 错误时，不处理路由。交给调用者
    return false;
  }

  /// 创建订单。返回order id
  Future<String?> _createOrder(
      PayArgs args, String asset, int paymentChannelId) async {
    context.showLoading();
    final AppAssetBuyIn appAssetBuyIn = AppAssetBuyIn(
      (b) => b
        ..payType = args.type
        ..appAsset = asset
        ..paymentChannelId = paymentChannelId,
    );
    try {
      final resp = await BaseNetWork.instance.openapi
          .getMarketApi()
          .buy(appAssetBuyIn: appAssetBuyIn);
      context.hideLoading();

      if (resp.data!.code != 0) {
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
        final anyChecker = await checker.check(response: resp);
        if (anyChecker != null) {
          anyChecker.process(context);
          return null;
        }

        /// 其他错误默认弹窗
        presentBuyFailDialog(
          context,
          onConfirm: () {
            /// 关闭当前弹窗
            AppDialog.dismiss(context);
          },
        );
        return null;
      }

      return resp.data!.data!;
    } catch (e) {
      context.hideLoading();
      toastInfo(e.asErrorString());
      return null;
    }
  }

  /// 创建订单。返回order id
  Future<String?> _createDQFOrder(
      String marketHashName, double price, int paymentChannelId) async {
    context.showLoading();
    try {
      final buyResp =
          await BaseNetWork.instance.openapiLongTime.getMarketApi().dQFBuy(
        dQFBuy: DQFBuy((i) {
          i.price = price.toString();
          i.marketHashName = marketHashName;
          i.paymentChannelId = paymentChannelId;
        }),
      );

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
            RequirementItem.steamInventoryPublic,
            RequirementItem.orderCountBuffer,
            RequirementItem.tradeOfferBuffer,
            RequirementItem.waitingPayBuffer,
          ],
        );
        final anyChecker = await checker.check(response: buyResp);
        context.hideLoading();
        if (anyChecker != null) {
          final ret = await anyChecker.process(context);
          if (anyChecker is BalanceChecker && ret is DialogPopValueNavigate) {
            PageNameEnum? page =
                _contextOfReadProvider?.read<EventTrackerContext?>()?.page;
            if (page != null) {
              EventTrackerBuy.payPanelRecharge(page);
            }
            context.router.pushNamed(RouteName.myWallet);
          }
          return null;
        }

        /// 其他错误默认弹窗
        presentBuyFailDialog(
          context,
          onConfirm: () {
            /// 关闭当前弹窗
            AppDialog.dismiss(context);
          },
        );
        return null;
      }
      return buyResp.data!.data!;
    } catch (e) {
      context.hideLoading();
      toastInfo(e.asErrorString());
      return null;
    }
  }

  /// 根据order_id获取订单信息
  Future<String?> getPayInfo(String orderId) async {
    context.showLoading();
    try {
      final resp =
      await BaseNetWork.instance.openapiLongTime.getMarketApi().payInfo(orderId:orderId);

      if (resp.data!.code != 0) {
        /// 校验特殊错误类型
        final checker = RequirementChecker.only(
          items: [
            RequirementItem.account,
            RequirementItem.buy,
            RequirementItem.marketNotExist,
            RequirementItem.steamCookie,
            RequirementItem.inventoryBuffer,
            RequirementItem.steamInventoryPublic,
            RequirementItem.orderCountBuffer,
            RequirementItem.tradeOfferBuffer,
            RequirementItem.waitingPayBuffer,
          ],
        );
        final anyChecker = await checker.check(response: resp);
        context.hideLoading();
        if (anyChecker != null) {
          return null;
        }

        /// 其他错误默认弹窗
        presentBuyFailDialog(
          context,
          onConfirm: () {
            /// 关闭当前弹窗
            AppDialog.dismiss(context);
          },
        );
        return null;
      }
      context.hideLoading();
      return resp.data!.data;
    } catch (e) {
      context.hideLoading();
      toastInfo(e.asErrorString());
      return null;
    }
  }

  /// 检查余额是否充足
  Future<bool> _checkIfBalanceEnough(PayArgs args, double required) async {
    if (args.function != 'callBalancePay') {
      return true;
    }
    final balanceChecker = BalanceChecker(required: required);
    final matched = await balanceChecker.match();
    if (matched) {
      final ret = await balanceChecker.process(context);
      if (ret is DialogPopValueNavigate) {
        PageNameEnum? page =
            _contextOfReadProvider?.read<EventTrackerContext?>()?.page;
        if (page != null) {
          EventTrackerBuy.payPanelRecharge(page);
        }
        context.router.pushNamed(RouteName.myWallet);
      }
      return false;
    }
    return true;
  }

  /// 选择支付方式。若没有合适的支付方式，则报错，出现错误时，方法内部进行处理。
  /// 若成功返回，调用方继续后续步骤。
  Future<PayArgs?> _choosePayment(
    String amount,
    int businessType,
  ) async {
    context.showLoading();
    try {
      final paymentResp = await BaseNetWork.instance.openapi
          .getPaymentChannelApi()
          .paymentChannelAvailableList(
            amount: amount,
            clientType: Platform.isAndroid ? 4 : (Platform.isIOS ? 3 : 2),
            businessType: businessType,
          );
      context.hideLoading();
      if (paymentResp.data!.code != 0) {
        toastInfo(paymentResp.data!.msg ?? S.current.unknownError);
        return null;
      }
      return await ModalBottomSheet<PayArgs>(
        builder: (BuildContext context) {
          return PaySelection(
            amount: amount,
            businessType: businessType,
            onPay: (int payType, String payFunction, int paymentChannelId,
                String currency) {
              ModalBottomSheet.dismiss<PayArgs>(
                context,
                PayArgs(
                  type: payType,
                  function: payFunction,
                  channelId: paymentChannelId,
                ),
              );
            },
            channels: paymentResp.data!.data!.toList(),
          );
        },
        height: 450,
      ).present(context);
    } catch (_) {
      context.hideLoading();

      /// 获取支付方式出错，直接提示网络错误
      toastInfo(S.current.networkError + " " + S.current.pleaseRetry);
      return null;
    }
  }

  /// 校验本地购买条件
  Future<bool> _checkIfHaveBuyPermission() async {
    final checker = RequirementChecker.only(items: [
      RequirementItem.login,
      RequirementItem.account,
      RequirementItem.buy,
    ]);
    final anyChecker = await checker.check();
    if (anyChecker != null) {
      anyChecker.process(context);
      return false;
    }
    return true;
  }
}

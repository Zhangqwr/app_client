import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/business_type.dart';
import 'package:cs2go_app/dialogs/dqf_buy_success_dialog.dart';
import 'package:cs2go_app/dialogs/failed_require_try_dialog.dart';
import 'package:cs2go_app/dialogs/pay_fail_dialog.dart';
import 'package:cs2go_app/dialogs/pay_success_dialog.dart';
import 'package:cs2go_app/dialogs/send_trade_offer_success_dialog.dart';
import 'package:cs2go_app/events/buy_success_event.dart';
import 'package:cs2go_app/events/market_not_exist_event.dart';
import 'package:cs2go_app/extensions/build_context.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/browser/invisible_paysolution_webview_page.dart';
import 'package:cs2go_app/pages/browser/steam_info_page_result.dart';
import 'package:cs2go_app/pages/order/list/buy_order_page.dart';
import 'package:cs2go_app/pages/order/order_service.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/payment_channel.dart';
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
import 'package:ffcache/ffcache.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

mixin BuyMixin<T extends StatefulWidget> on State<T> {
  BuildContext? _contextOfReadProvider;

  /// 属于State.context的子级。目前用于获取Provider中的数据。
  /// State中build方法中的context可能不在Provider的子集，造成无法获取Provider数据。
  updateEventTrackerUsedContext(BuildContext context) {
    _contextOfReadProvider = context;
  }

  /// 购买DQF物品
  /// fromPage 调起页面路由路径
  /// marketHashName 物品对应的HashName
  /// asset 购买物品对应的标识
  /// price 购买物品对应的价格
  /// currency 购买物品对应的价格的货币
  /// activityCode 活动代码（例如：0元购）
  Future<bool> buyDQFMarket(
      {required PageNameEnum fromPage,
      required String marketHashName,
      required String asset,
      required double price,
      required String currency,
      String? activityCode}) async {
    /// 验证购买权限
    final haveBuyPermission = await _checkIfHaveBuyPermission();
    if (!haveBuyPermission) {
      return false;
    }

    /// 选择支付方式
    final payArgs = await _choosePayment(
        fromPage: fromPage,
        amount: price.toString(),
        businessType: BusinessTypeEnum.buyDqf);
    if (payArgs == null) {
      return false;
    }

    /// 若为余额支付，检查余额是否充足
    final balanceEnough = await _checkIfBalanceEnough(payArgs, price);
    if (!balanceEnough) {
      return false;
    }

    /// 创建订单
    final orderId = await _createDQFOrder(
        marketHashName: marketHashName,
        asset: asset,
        price: price,
        paymentChannelId: payArgs.channelId,
        activityCode: activityCode);
    if (orderId == null) {
      return false;
    }

    final paySuccess = await payOrder(payArgs, orderId, price.toString());
    if (paySuccess) {
      String orderIdStr = orderId;
      if (orderId.startsWith("https://pay.sn/cs2go/")) {
        orderIdStr = orderId
            .replaceAll("https://pay.sn/cs2go/", "")
            .split("/")[1]
            .split("%2C")[0];
      }
      EventTrackerBuy.paySuccess(price, asset, true);
      eventBusUtil.emit(BuySuccessEvent(
        isDQF: true,
        marketHashName: marketHashName,
        activityCode: activityCode,
        orderId: orderIdStr,
      ));
      await presentDQFBuySuccessDialog(context);

      /// web 提醒去下载app
      // if (kIsWeb) {
      //   await presentDownloadAppDialog(context);
      // }
    }
    return true;
  }

  /// 购买一个商城物品
  /// fromPage 调起页面路由路径
  /// asset 购买物品对应的标识
  /// price 购买物品对应的价格
  /// currency 购买物品对应的价格的货币
  Future<bool> buyMarket(
      {required PageNameEnum fromPage,
      required String asset,
      required double price,
      required String currency}) async {
    /// 校验本地购买权限
    final haveBuyPermission = await _checkIfHaveBuyPermission();
    if (!haveBuyPermission) {
      return false;
    }

    /// 选择支付方式
    final payArgs = await _choosePayment(
        fromPage: fromPage,
        amount: price.toString(),
        businessType: BusinessTypeEnum.buy);
    if (payArgs == null) {
      return false;
    }

    /// 若为余额支付，检查余额是否充足
    final balanceEnough = await _checkIfBalanceEnough(payArgs, price);
    if (!balanceEnough) {
      return false;
    }

    /// 创建购买订单 * 此处如果是三方支付，返回的不是orderId，是请求支付二维码的url
    String? orderIdOrUrl =
        await _createOrder(payArgs, asset, payArgs.channelId);
    if (orderIdOrUrl == null) {
      return false;
    }

    /// 支付
    final paySuccess = await payOrder(payArgs, orderIdOrUrl, price.toString());
    if (paySuccess == false) {
      return false;
    }
    String orderId = orderIdOrUrl;
    if (orderIdOrUrl.startsWith("https://pay.sn/cs2go/")) {
      orderId = orderIdOrUrl
          .replaceAll("https://pay.sn/cs2go/", "")
          .split("/")[1]
          .split("%2C")[0];
    }

    EventTrackerBuy.paySuccess(price, asset, false);

    /// 发送购买成功通知，刷新数据
    eventBusUtil.emit(
      BuySuccessEvent(isDQF: false, orderId: orderId, appAsset: asset),
    );

    /// 发送报价流程。
    /// 无论是否需要客户端发送报价，都显示弹窗。
    final sendTradeOffer = await _confirmSendTradeOffer();
    if (sendTradeOffer == false) {
      return true;
    }

    /// 发送报价成功？
    final success = await sendTradeOfferForOrder(orderId);
    if (success) {
      final revealOrder = await _promptSendTradeOfferSuccess();
      if (revealOrder == true) {
        context.router.replaceNamed(BuyOrderPage.routeName);
      }
    }
    return success;
  }

  /// 发送报价
  /// 返回是否处理成功发起报价。若出错，会进行对应处理
  Future<bool> sendTradeOfferForOrder(String orderId) async {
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
            RequirementItem.steamCookie,
            RequirementItem.steamTradeAble,
            RequirementItem.partnerSteamTradeAble,
            RequirementItem.orderNotExist,
            RequirementItem.steamGuard,
          ],
        );
        final anyChecker = await checker.check(response: e);
        if (anyChecker != null) {
          // 上报购买失败
          EventTrackerBuy.clickMallSellingBuyFail(
              reason: anyChecker.eventTrackerReason);
          final ret = await anyChecker.process(context);

          /// 更新cookie成功后自动再次报价
          if (anyChecker is SteamCookieChecker && ret is DialogPopValueOk) {
            context.router
                .pushNamed<SteamInfoPageResult>(RouteName.steamUpdateCookie);
          }
          return false;
        }
      }

      /// 根据用户选择是否重试（重试？）
      final retry = await presentFailedRequireTryDialog(
          context, S.current.sendTradeOfferFailedRetryOrNot);
      if (retry == true) {
        /// 重试不在提示是否发送报价
        return sendTradeOfferForOrder(orderId);
      }

      /// 之前提示了是否重试的弹窗，这里不在提示失败
      return false;
    }

    /// 服务器返回不需要客户端发送报价，直接提示成功
    if (!needsSendTradeOffer) {
      context.hideLoading();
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
            RequirementItem.steamTradeAble,
            RequirementItem.partnerSteamTradeAble,
            RequirementItem.orderNotExist,
            RequirementItem.steamGuard,
          ],
        );
        final anyChecker = await checker.check(response: e);
        if (anyChecker != null) {
          // 上报购买失败
          EventTrackerBuy.clickMallSellingBuyFail(
              reason: anyChecker.eventTrackerReason);
          final ret = await anyChecker.process(context);

          /// 更新cookie成功后自动再次报价
          if (anyChecker is SteamCookieChecker && ret is DialogPopValueOk) {
            final updated = await context.router
                .pushNamed<SteamInfoPageResult>(RouteName.steamUpdateCookie);
            if (updated is SteamInfoPageSuccessResult) {
              return sendTradeOfferForOrder(orderId);
            }
          }
          return false;
        }
      }
      await _promptSendTradeOfferFailed(message: e.asErrorString());
      return false;
    }

    /// 开始发送报价
    try {
      final success = await OrderService.sendOrderTradeOffer(
        orderId: orderId,
        metaData: tradeOfferRequest,
        isBuy: true,
      );
      context.hideLoading();
      if (success) {
        return true;
      }
      await _promptSendTradeOfferFailed();
      return false;
    } catch (e) {
      context.hideLoading();
      await _promptSendTradeOfferFailed(message: e.asErrorString());
      return false;
    }
  }

  /// 支付订单。错误情况已处理
  Future<bool> payOrder(
      PayArgs payArg, String orderIdOrUrl, String price) async {
    switch (payArg.function) {
      case "callBalancePay":

        /// 余额支付的，后台在购买接口会直接扣费，不在进行处理
        return true;
      case "callAlipay":
        return false;
      case "callApplePay":
        return false;
      case "callWechatPay":
        return false;
      case "callServerPaySolution":
        context.showLoading();

        /// 获取支付二维码
        String? qr;
        try {
          final resp = await BaseNetWork.instance.openapi
              .getPaymentChannelApi()
              .promptPayQR(
                  amount: price,
                  channelId: payArg.channelId,
                  url: orderIdOrUrl);

          context.hideLoading();
          if (resp.data?.code != 0) {
            toastInfo(resp.data?.msg ?? S.current.unknownError);
            return false;
          }
          qr = resp.data?.data?.qr;
        } catch (e) {
          context.hideLoading();
          toastInfo(e.asErrorString());
        }
        if (qr == null) {
          return false;
        }

        final payRet = await NavigatorUtils.push(
            context,
            PromptPayPageRoute(
              qrcode: qr,
              url: orderIdOrUrl,
              currency: defaultUserModel.currency(),
              businessType: BusinessTypeEnum.buy.typeCode,
            ));
        return payRet != null && (payRet as String).isNotEmpty;
      case "callPaySolution":
        context.showLoading();
        String? qrcode = await NavigatorUtils.pushTransparentPage<String>(
            context: context,
            page: InvisiblePaySolutionWebViewPage(orderIdOrUrl));
        if (qrcode == null || qrcode.isEmpty || qrcode == "failed") {
          return false;
        }
        qrcode = qrcode.replaceAll("\"", "");
        String orderId = orderIdOrUrl
            .replaceAll("https://pay.sn/cs2go/", "")
            .split("/")[1]
            .split("%2C")[0];
        final cache = FFCache(name: 'pay_code');
        await cache.init();
        await cache.setStringWithTimeout(
            orderId, qrcode, Duration(minutes: 15));
        context.hideLoading();

        /// 显示二维码页面
        final payRet = await NavigatorUtils.push<dynamic>(
            context,
            PromptPayPageRoute(
              qrcode: qrcode,
              url: orderIdOrUrl,
              currency: defaultUserModel.currency(),
              businessType: BusinessTypeEnum.buy.typeCode,
            ));
        final success = payRet != null && (payRet as String).isNotEmpty;
        return success;
      case "callPaySolutionTrueMoney":
        toastInfo("开发中");
        return false;
    }
    return false;
  }

  /// 请求用户授权发送报价。true代表发送报价
  Future<bool> _confirmSendTradeOffer() async {
    final send = await presentPaySuccessDialog(context);
    return send == true;
  }

  /// 弹窗发送报价成功的弹窗。
  /// 返回是否已经处理了路由。
  Future<bool?> _promptSendTradeOfferSuccess() async {
    return presentSendOfferSuccessDialog(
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
  }

  /// 处理发送报价失败。
  /// 返回是否已经处理了路由。
  Future<bool> _promptSendTradeOfferFailed({String? message}) async {
    await presentBuyFailDialog(
      context,
      message: message,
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
      Response<PackStr> resp;
      if (kIsWeb) {
        resp = await BaseNetWork.instance.openapi
            .getMarketApi()
            .webBuy(appAssetBuyIn: appAssetBuyIn);
      } else {
        resp = await BaseNetWork.instance.openapi
            .getMarketApi()
            .buy(appAssetBuyIn: appAssetBuyIn);
      }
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
            RequirementItem.steamTradeAble,
            RequirementItem.partnerSteamTradeAble,
            RequirementItem.steamTradeLink,
            RequirementItem.steamInventoryPublic,
            RequirementItem.steamRegisterTime,
            RequirementItem.steamGuard,
          ],
        );
        final anyChecker = await checker.check(response: resp);
        if (anyChecker != null) {
          // 上报购买失败
          EventTrackerBuy.clickMallSellingBuyFail(
              reason: anyChecker.eventTrackerReason);
          // 上报Cookie失效，可能存在重复，考虑删除
          if (anyChecker is SteamCookieChecker) {
            EventTrackerBuy.buySteamCookieInvalid();
          }
          final ret = await anyChecker.process(context);
          if (anyChecker is MarketNotExistChecker) {
            eventBusUtil.emit(MarketNotExistEvent(appAsset: asset));
          }
          if (anyChecker is SteamCookieChecker && ret is DialogPopValueOk) {
            context.router.pushNamed(RouteName.steamUpdateCookie);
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

      return resp.data!.data!;
    } catch (e) {
      context.hideLoading();
      toastInfo(e.asErrorString());
      return null;
    }
  }

  /// 创建dqf订单。返回order id
  Future<String?> _createDQFOrder(
      {required String marketHashName,
      required String asset,
      required double price,
      required int paymentChannelId,
      String? activityCode}) async {
    context.showLoading();
    try {
      final buyResp =
          await BaseNetWork.instance.openapiLongTime.getMarketApi().dQFBuyV2(
        dQFBuyV2: DQFBuyV2((i) {
          i.price = price.toString();
          i.marketHashName = marketHashName;
          i.marketId = asset;
          i.activityCode = activityCode;
        }),
      );
      context.hideLoading();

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
            RequirementItem.steamTradeLink,
            RequirementItem.steamInventoryPublic,
            RequirementItem.steamRegisterTime,
            RequirementItem.steamGuard,
          ],
        );
        final anyChecker = await checker.check(response: buyResp);
        if (anyChecker != null) {
          // 上报购买失败
          EventTrackerBuy.clickMallSellingBuyFail(
              reason: anyChecker.eventTrackerReason);
          // 上报Cookie失效，可能存在重复，考虑删除
          if (anyChecker is SteamCookieChecker) {
            EventTrackerBuy.buySteamCookieInvalid();
          }
          final ret = await anyChecker.process(context);
          if (anyChecker is BalanceChecker && ret is DialogPopValueNavigate) {
            PageNameEnum? page =
                _contextOfReadProvider?.read<EventTrackerContext?>()?.page;
            if (page != null) {
              EventTrackerBuy.payPanelRecharge(page);
            }
            context.router.pushNamed(RouteName.myWallet);
          } else if (anyChecker is MarketNotExistChecker) {
            eventBusUtil.emit(MarketNotExistEvent(appAsset: asset));
          } else if (anyChecker is SteamCookieChecker &&
              ret is DialogPopValueOk) {
            context.router.pushNamed(RouteName.steamUpdateCookie);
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
      final resp = await BaseNetWork.instance.openapiLongTime
          .getMarketApi()
          .payInfo(orderId: orderId);
      context.hideLoading();
      if (resp.data!.code != 0) {
        return null;
      }
      return resp.data!.data;
    } catch (e) {
      context.hideLoading();
      toastInfo(e.asErrorString());
      return null;
    }
  }

  /// 选择支付方式。若没有合适的支付方式，则报错，出现错误时，方法内部进行处理。
  /// 若成功返回，调用方继续后续步骤。
  Future<PayArgs?> _choosePayment({
    required PageNameEnum fromPage,
    required String amount,
    required BusinessTypeEnum businessType,
  }) async {
    context.showLoading();

    // 打点：调起支付
    EventTrackerBuy.payPanelShow(fromPage, amount.toDoubleOr(0));
    try {
      final paymentResp = await BaseNetWork.instance.openapi
          .getPaymentChannelApi()
          .paymentChannelAvailableList(
            amount: amount,
            clientType: kIsWeb
                ? 2
                : Platform.isAndroid
                    ? 4
                    : (Platform.isIOS ? 3 : 2),
            businessType: businessType.typeCode,
            channelSources: [
              PayChannel.balance,
              PayChannel.paySolution,
              PayChannel.paySolutionTrueMoney,
            ].asParameter,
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
              // 上报确认支付
              EventTrackerBuy.payPanelConfirm(
                  fromPage, payFunction, amount.toDoubleOr(0));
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
        height: 400,
      ).present(context);
    } catch (_) {
      context.hideLoading();

      /// 获取支付方式出错，直接提示网络错误
      toastInfo(S.current.networkError + " " + S.current.pleaseRetry);
      return null;
    }
  }

  /// 检查余额是否充足（内部包含购买失败上报，只能用于购买流程）
  Future<bool> _checkIfBalanceEnough(PayArgs args, double required) async {
    if (args.function != 'callBalancePay') {
      return true;
    }
    final balanceChecker = BalanceChecker(required: required);
    final matched = await balanceChecker.match();
    if (matched) {
      // 上报购买失败
      EventTrackerBuy.clickMallSellingBuyFail(
          reason: balanceChecker.eventTrackerReason);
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

  /// 校验本地购买条件（内部包含购买失败上报，只能用于购买流程）
  Future<bool> _checkIfHaveBuyPermission() async {
    final checker = RequirementChecker.only(items: [
      RequirementItem.login,
      RequirementItem.account,
      RequirementItem.buy,
    ]);
    final anyChecker = await checker.check();
    if (anyChecker != null) {
      // 上报购买失败
      EventTrackerBuy.clickMallSellingBuyFail(
          reason: anyChecker.eventTrackerReason);
      anyChecker.process(context);
      return false;
    }
    return true;
  }
}

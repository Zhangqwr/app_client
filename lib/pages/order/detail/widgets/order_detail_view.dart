import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/dialogs/cancel_order_confirm_dialog.dart';
import 'package:cs2go_app/dialogs/cancel_order_delayed_dialog.dart';
import 'package:cs2go_app/dialogs/cancel_order_fail_dialog.dart';
import 'package:cs2go_app/dialogs/cancel_order_success_dialog.dart';
import 'package:cs2go_app/dialogs/dqf_buy_success_dialog.dart';
import 'package:cs2go_app/dialogs/send_trade_offer_success_dialog.dart';
import 'package:cs2go_app/events/buy_success_event.dart';
import 'package:cs2go_app/extensions/build_context.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/packages/counter/src/counter.dart';
import 'package:cs2go_app/pages/order/detail/widgets/join_steam_time.dart';
import 'package:cs2go_app/pages/order/detail/widgets/order_props.dart';
import 'package:cs2go_app/pages/order/mixin/buy_mixin.dart';
import 'package:cs2go_app/pages/order/order_extension.dart';
import 'package:cs2go_app/pages/order/order_status_action_enum.dart';
import 'package:cs2go_app/pages/stocks/widgets/safe_area_bar.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/routes/routes_order.dart';
import 'package:cs2go_app/utils/debounce_throttle.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:cs2go_app/widgets/button/button.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/state_future_builder.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:ffcache/ffcache.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

import '../../../browser/invisible_paysolution_webview_page.dart';
import 'header.dart';
import 'order_accessory.dart';

/// 订单详情视图
class OrderDetailView extends StatefulWidget {
  const OrderDetailView({Key? key, required this.orderId, this.pageFrom})
      : super(key: key);

  /// 订单id
  final String orderId;

  /// 来源页面
  final PageNameEnum? pageFrom;

  @override
  _OrderDetailViewState createState() => _OrderDetailViewState();
}

class _OrderDetailViewState extends State<OrderDetailView> with BuyMixin {
  // 用来表示第一次初始化
  bool customFirstInit = false;
  Future<Order>? _future;

  _setFuture(Future<Order>? future) {
    _future?.then((value) => Counter.removeByKey(value.orderId));
    _future = future;
  }

  Future<Order> _fetchOrderInfo() async {
    final response = await BaseNetWork.instance.openapi
        .getOrderApi()
        .orderInfo(orderId: widget.orderId);
    if (response.data!.code != 0) {
      throw response.data!.msg ?? S.current.unknownError;
    }
    return response.data!.data!;
  }

  _reloadOrder({bool usingSetState = true}) {
    if (usingSetState) {
      setState(() {
        _setFuture(_fetchOrderInfo());
        _traceByFuture();
      });
      return;
    }

    _setFuture(_fetchOrderInfo());
    _traceByFuture();
  }

  /// 事件跟踪
  _traceByFuture() {
    if (customFirstInit == true) {
      return;
    }
    customFirstInit = true;
    _future?.then((value) {
      EventTrackerOrder.enterOrderDetailPage(
          widget.pageFrom, value.orderStatus ?? 0);
    });
  }

  @override
  void initState() {
    super.initState();
    _reloadOrder(usingSetState: false);
  }

  @override
  Widget build(BuildContext context) {
    return StateFutureBuilder<Order>(
      future: _future,
      builder: (BuildContext context, Order order) {
        return Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  Header(
                    order: order,
                    onExpired: () {
                      _reloadOrder();
                    },
                  ),
                  if (order.isSeller)
                    JoinSteamTime(
                      isBuyer: false,
                      time: order.buyerSteamTime,
                    ),
                  OrderAccessory(order: order),
                  OrderProps(order: order),
                ],
              ),
            ),
            if (order.getTips().hasAction) _buildOperationBar(context, order),
          ],
        );
      },
      errorWidgetBuilder: (BuildContext context, Object error) {
        return showPlaceholderError(
          context: context,
          showText: error.asErrorString(),
          onTap: () {
            _reloadOrder();
          },
        );
      },
    );
  }

  /// 底部的操作按钮
  Widget _buildOperationBar(BuildContext context, Order data) {
    final tips = data.getTips();
    return SafeAreaBar(color: AppColors.colorFFF, children: [
      Divider(
        height: 1,
      ),
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        child: SizedBox(
          height: 37,
          child: AppButton.positive(
            text: tips.actionLabel ?? "",
            alignment: Alignment.center,
            onPressed: debounce(() {
              _dispatchOrderActions(data);
            }),
          ),
        ),
      )
    ]);
  }

  _dispatchOrderActions(Order data) {
    OrderStatusActionType? action = data.getTips().action;
    if (action == null) {
      toastInfo(S.current.pleaseCheckOrderStatus);
      return;
    }
    switch (action) {
      case OrderStatusActionType.none:
        break;
      case OrderStatusActionType.fillInfo:
        // TODO: Handle this case.
        break;
      case OrderStatusActionType.continueToPay:
        _payOrder(data);
        EventTrackerOrder.clickOrderDetailOperationBtn('继续支付');
        break;
      case OrderStatusActionType.sendTradeOffer:
        _deliverOrder(data);
        EventTrackerOrder.clickOrderDetailOperationBtn('发报价');
        break;
      case OrderStatusActionType.confirmTradeOffer:
        _receiveOrder(data);
        EventTrackerOrder.clickOrderDetailOperationBtn('收报价');
        break;
      case OrderStatusActionType.confirmToken:
        _confirmToken(data);
        EventTrackerOrder.clickOrderDetailOperationBtn('Steam令牌确认');
        break;
      case OrderStatusActionType.cancelOrder:
        _cancelOrder(data);
        break;
    }
  }

  _cancelOrder(Order order) async {
    if (!mounted || !order.isCancellable) {
      presentCancelOrderDelayedDialog(context);
      return;
    }

    /// dqf订单，通过接口取消。用户直接的订单，自己取消
    if (order.isDQFOrder) {
      final ret = await presentCancelDQFOrderConfirmDialog(context);
      if (ret != true) {
        return;
      }
      if ((order.cancelStatus ?? 0) > 0) {
        context.showLoading();
        await Future.delayed(Duration(seconds: 1));
        context.hideLoading();
        await presentCancelOrderSuccessDialog(context);
        _reloadOrder();
        return;
      }
      try {
        context.showLoading();
        final resp = await BaseNetWork.instance.openapi
            .getOrderApi()
            .cancelOrder(
                orderIdParam: OrderIdParam((i) => i.orderId = order.orderId));
        context.hideLoading();
        if (resp.data?.code == 0) {
          await presentCancelOrderSuccessDialog(context);
        } else {
          await presentCancelOrderFailDialog(
              context, resp.data?.msg ?? S.current.unknownError);
        }
        _reloadOrder();
      } catch (e) {
        context.hideLoading();
        presentCancelOrderFailDialog(context, e.asErrorString());
      }
    } else {
      final ret = await presentCancelOrderConfirmDialog(context);
      if (ret != true) {
        return;
      }
      _revealSteamTradeOffers();
    }
  }

  _revealSteamTradeOffers() async {
    var _userModel = Provider.of<UserModel>(context, listen: false);
    final url =
        "https://steamcommunity.com/profiles/${_userModel.user?.steamId}/tradeoffers/sent/";
    await context.router.push(RevealSteamURLPageRoute(url: url));
    _reloadOrder();
  }

  /// 未支付的需要支付
  _payOrder(Order order) async {
    context.showLoading();
    switch (order.payType) {
      case 4:

        /// 请求支付信息
        String url = "";
        final ret = await getPayInfo(order.orderId);
        if (ret != null) {
          url = ret;
          final cache = FFCache(name: 'pay_code');
          await cache.init();

          /// 先判断缓存中是否存在有效二维码
          if (await cache.has(order.orderId)) {
            final payCode = await cache.getString(order.orderId);
            if (payCode as String != "") {
              /// 显示二维码页面
              final payRet = await NavigatorUtils.push(
                  context,
                  PromptPayPageRoute(
                      qrcode: payCode,
                      url: url,
                      currency: order.buyerCurrency,
                      businessType: order.type));
              context.hideLoading();
              _reloadOrder();
              if (payRet != null && payRet != "") {
                eventBusUtil.emit(BuySuccessEvent(
                  isDQF: order.type == 6,
                  marketHashName: order.marketHashName,
                  orderId: payRet.toString(),
                ));
                if (order.type == 6) {
                  await presentDQFBuySuccessDialog(context);
                } else {
                  /// 发送报价流程。无论是否需要客户端发送报价，都显示弹窗。
                  final success =
                      await sendTradeOfferForOrder(payRet.toString());
                  if (success) {
                    context.router.replaceNamed(OrderRoutesName.buyOrder);
                  }
                }
              }
            }
          } else {
            context.showLoading();
            // 如果没有缓存二维码，请求二维码并进行缓存
            String? qrcode = await NavigatorUtils.pushTransparentPage<String>(
                context: context, page: InvisiblePaySolutionWebViewPage(url));
            if (qrcode == null || qrcode.isEmpty || qrcode == "failed") {
              context.hideLoading();
              return false;
            }
            qrcode = qrcode.replaceAll("\"", "");
            String orderId = url
                .replaceAll("https://pay.sn/cs2go/", "")
                .split("/")[1]
                .split("%2C")[0];
            final cache = FFCache(name: 'pay_code');
            await cache.init();
            await cache.setStringWithTimeout(
                orderId, qrcode, Duration(minutes: 15));
            _payOrder(order);
          }
        }
        break;
      default:
        toastInfo(S.current.fail);
        context.hideLoading();
        break;
    }
  }

  /// 待发报价的需要发报价
  _deliverOrder(Order order) async {
    /// 发送报价成功？
    final success = await sendTradeOfferForOrder(order.orderId);
    if (success == true) {
      presentSendOfferSuccessDialog(
        context,
        enableConfirm: false,
        onCancel: () {
          /// 关闭当前弹窗
          AppDialog.dismiss(context, true);
        },
      );
    }

    /// 发送报价之后，不管结果如何都刷新一次订单信息
    _reloadOrder();
  }

  /// 确认令牌。只提醒
  _confirmToken(Order data) {
    toastInfo(S.current.pleaseConfirmToken);
  }

  /// 待接收报价的需要接收报价
  _receiveOrder(Order data) async {
    String url =
        "https://steamcommunity.com/tradeoffer/" + data.tradeOfferId.toString();
    _revealSteamURL(url);
  }

  _revealSteamURL(String url) async {
    var _userModel = Provider.of<UserModel>(context, listen: false);
    String title = "STEAM";
    String? token = await _userModel.getToken();
    NavigatorUtils.push(
      context,
      SteamWebViewPageRoute(
        token: token,
        title: title,
        url: url,
        initialCookies: SteamUtils.getSteamCookies(),
      ),
    ).then((data) async {
      _reloadOrder();
    });
  }
}

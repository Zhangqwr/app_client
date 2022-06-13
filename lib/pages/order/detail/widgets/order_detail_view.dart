import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/dialogs/dqf_buy_success_dialog.dart';
import 'package:cs2go_app/events/buy_success_event.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/browser/invisible_paysolution_webview_page.dart';
import 'package:cs2go_app/pages/order/detail/widgets/join_steam_time.dart';
import 'package:cs2go_app/pages/order/detail/widgets/order_props.dart';
import 'package:cs2go_app/pages/order/list/buy_order_page.dart';
import 'package:cs2go_app/pages/order/mixin/buy_mixin.dart';
import 'package:cs2go_app/pages/order/order_extension.dart';
import 'package:cs2go_app/pages/order/order_status_action_enum.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/debounce_throttle.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/extension_context_loading.dart';
import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:cs2go_app/widgets/safe_area_bottom_single_button.dart';
import 'package:cs2go_app/widgets/state_future_builder.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:ffcache/ffcache.dart';

import 'header.dart';
import 'order_accessory.dart';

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
        _future = _fetchOrderInfo();
        _traceByFuture();
      });
      return;
    }

    _future = _fetchOrderInfo();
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
        bool needsOption = order.getTips().hasAction;
        return Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  Header(order: order),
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
            if (needsOption && !order.isWaitingCheck)
              _buildOperationBar(context, order),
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
    return SafeAreaBottomSingleButton(
      title: data.getTips().actionLabel ?? '',
      onPressed: debounce(() {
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
        }
      }),
    );
  }

  /// 未支付的需要支付
  _payOrder(Order order) async {
    context.showLoading();
    switch (order.payType) {
      case 4:
        /// 请求支付信息
        String url = "";
        final ret = await getPayInfo(order.orderId);
        if(ret!=null) {
          url = ret;
          final cache = FFCache(name: 'pay_code');
          await cache.init();
          /// 先判断缓存中是否存在有效二维码
          if (await cache.has(order.orderId)) {
            final payCode = await cache.getString(order.orderId);
            if (payCode as String != "") {
              /// 显示二维码页面
              NavigatorUtils.push(
                  context,
                  PromptPayPageRoute(
                      qrcode: payCode,
                      url: url,
                      currency: order.buyerCurrency,
                      businessType: order.type))
                  .then((data) async {
                /// 支付成功回调
                if ((data as String).isNotEmpty) {
                  eventBusUtil.emit(BuySuccessEvent(
                    isDQF: order.type == 6,
                    marketHashName: order.marketHashName,
                    orderId: data,
                  ));
                  if (order.type == 6) {
                    await presentDQFBuySuccessDialog(context);
                  } else {
                    /// 发送报价流程。无论是否需要客户端发送报价，都显示弹窗。
                    final success = await sendTradeOfferForOrder(data);
                    if (success) {
                      context.router.replaceNamed(BuyOrderPage.routeName);
                    }
                  }
                }
                context.hideLoading();
              });
            }
          }else{
            /// 缓存中无有效验证码 TODO: 理论上已不可继续支付，为以后过期时间不同步保留
            Navigator.push(
                context,
                PageRouteBuilder(
                  opaque: false,
                  pageBuilder: (_, __, ___) =>
                      InvisiblePaySolutionWebViewPage(url),
                )).then((data) async {
              context.hideLoading();
              if (data == "failed") {
                toastInfo(S.current.fail);
                return;
              }
              String qrData = (data as String?)!.replaceAll("\"", "");
              await cache.setStringWithTimeout(order.orderId, qrData, Duration(minutes: 15));
              /// 显示二维码页面
              NavigatorUtils.push(
                  context,
                  PromptPayPageRoute(
                      qrcode: qrData,
                      url: url,
                      currency: order.buyerCurrency,
                      businessType: order.type))
                  .then((data) async {
                /// 支付成功回调
                if ((data as String).isNotEmpty) {
                  eventBusUtil.emit(BuySuccessEvent(
                    isDQF: order.type==6,
                    marketHashName: order.marketHashName,
                    orderId: data,
                  ));
                  if(order.type==6){
                    await presentDQFBuySuccessDialog(context);
                  }else{
                    /// 发送报价流程。无论是否需要客户端发送报价，都显示弹窗。
                    final success = await sendTradeOfferForOrder(data);
                    if (success) {
                      context.router.replaceNamed(BuyOrderPage.routeName);
                    }
                  }
                }
                context.hideLoading();
              });
            });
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
    await sendTradeOfferForOrder(order.orderId, false);

    /// 发送报价之后，不管结果如何都刷新一次订单信息
    _reloadOrder();
  }

  /// 确认令牌。只提醒
  _confirmToken(Order data) {
    toastInfo(S.current.pleaseConfirmToken);
  }

  /// 待接收报价的需要接收报价
  _receiveOrder(Order data) async {
    var _userModel = Provider.of<UserModel>(context, listen: false);
    String title = "STEAM";
    String? token = await _userModel.getToken();
    String url =
        "https://steamcommunity.com/tradeoffer/" + data.tradeOfferId.toString();
    url = Uri.encodeComponent(url);
    NavigatorUtils.push(
            context,
            SteamWebViewPageRoute(
                token: token,
                title: title,
                url: url,
                initialCookies: SteamUtils.getSteamCookies()))
        .then((data) async {
      _reloadOrder();
    });
  }
}

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/dialogs/send_trade_offer_success_dialog.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/browser/steam_webview_page.dart';
import 'package:cs2go_app/pages/order/detail/widgets/join_steam_time.dart';
import 'package:cs2go_app/pages/order/detail/widgets/order_props.dart';
import 'package:cs2go_app/pages/order/order_extension.dart';
import 'package:cs2go_app/pages/order/order_service.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/debounce_throttle.dart';
import 'package:cs2go_app/utils/extension_context_loading.dart';
import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:cs2go_app/widgets/safe_area_bottom_single_button.dart';
import 'package:cs2go_app/widgets/state_future_builder.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

import 'header.dart';
import 'order_accessory.dart';

class OrderDetailView extends StatefulWidget {
  const OrderDetailView(
      {Key? key, required this.orderId, required this.pageFrom})
      : super(key: key);

  /// 订单id
  final String orderId;

  /// 来源页面
  final PageNameEnum? pageFrom;

  @override
  _OrderDetailViewState createState() => _OrderDetailViewState();
}

class _OrderDetailViewState extends State<OrderDetailView> {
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
        bool needsOption = order.getTips().action != null;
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
          showText: error.toString().substring(0, 200),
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
      title: data.getTips().action ?? '',
      onPressed: debounce(() {
        if (data.isTokenConforming) {
          _confirmToken(data);
          EventTrackerOrder.clickOrderDetailOperationBtn('Steam令牌确认');
        } else if (data.isWaitingReceive) {
          _receiveOrder(data);
          EventTrackerOrder.clickOrderDetailOperationBtn('收报价');
        } else if (data.isWaitingSend) {
          _deliverOrder(data);
          EventTrackerOrder.clickOrderDetailOperationBtn('发报价');
        } else if (data.isWaitingPay) {
          _payOrder(data);
          EventTrackerOrder.clickOrderDetailOperationBtn('继续支付');
        }
      }),
    );
  }

  /// 未支付的需要支付
  _payOrder(Order data) {
    toastInfo('立即支付');
  }

  /// 待发报价的需要发报价
  _deliverOrder(Order order) async {
    context.showLoading();
    try {
      final metaData =
          await OrderService.prepareSendingTradeOffer(order.orderId);
      final success =
          await OrderService.sendOrderTradeOffer(order.orderId, metaData);
      if (success) {
        _reloadOrder();
        presentSendOfferSuccessDialog(
          context,
          enableConfirm: false,
          onCancel: () {
            context.router.pop();
          },
        );
      }
    } on Response<dynamic> catch (resp) {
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
      toastInfo(S.current.pleaseRetry);
    } finally {
      context.hideLoading();
    }
  }

  /// 确认令牌。只提醒
  _confirmToken(Order data) {
    toastInfo('请前往Steam令牌确认');
  }

  /// 待接收报价的需要接收报价
  _receiveOrder(Order data) async {
    var _userModel = Provider.of<UserModel>(context, listen: false);
    String title = "STEAM";
    String? token = await _userModel.getToken();
    String url =
        "https://steamcommunity.com/tradeoffer/" + data.tradeOfferId.toString();
    url = Uri.encodeComponent(url);
    NavigatorUtils.push(context,
        SteamWebViewPageRoute(
            token:token, title:title, url:url, initialCookies: SteamUtils.getSteamCookies())
    )
    .then((data) async {
      _reloadOrder();
    });
  }
}

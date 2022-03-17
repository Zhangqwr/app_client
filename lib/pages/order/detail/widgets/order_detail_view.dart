import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/api/api_config.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/main.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/order/detail/widgets/order_props.dart';
import 'package:cs2go_app/pages/order/order_extension.dart';
import 'package:cs2go_app/pages/stocks/widgets/safe_area_bar.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/state_future_builder.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:cs2go_app/widgets/webview_page.dart';
import 'package:cs2go_app/widgets/yellow_button.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

import 'header.dart';
import 'order_accessory.dart';

class OrderDetailView extends StatefulWidget {
  const OrderDetailView({Key? key, required this.orderId}) : super(key: key);

  /// 订单id
  final String orderId;

  @override
  _OrderDetailViewState createState() => _OrderDetailViewState();
}

class _OrderDetailViewState extends State<OrderDetailView> {
  Future<Order>? _future;
  Future<Order> _reloadOrder() async {
    final response =
        await getOpenapi().getOrderApi().orderInfo(orderId: widget.orderId);
    if (!response.isSuccess) {
      throw response.statusMessage ?? '未知网络错误';
    }
    if (response.data!.code != 0) {
      throw response.data!.msg ?? '未知服务器错误';
    }
    return response.data!.data!;
  }

  @override
  void initState() {
    super.initState();
    _future = _reloadOrder();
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
                  Header(order: order),
                  OrderAccessory(order: order),
                  OrderProps(order: order),
                ],
              ),
            ),
            if (order.getTips().action != null)
              _buildOperationBar(context, order),
          ],
        );
      },
      errorWidgetBuilder: (BuildContext context, Object error) {
        return showPlaceholderError(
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
    return SafeAreaBar(
      children: [
        const Divider(
          height: 1,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Dimens.gap15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              YellowButtonWidget(
                text: data.getTips().action ?? '',
                onPressed: () {
                  if (data.isWaitingPay) {
                    _payOrder(data);
                  } else if (data.isWaitingSend) {
                    _deliverOrder(data);
                  } else if (data.isWaitingReceive) {
                    _receiveOrder(data);
                  } else {
                    toastInfo('该订单无需操作');
                  }
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// 未支付的需要支付
  _payOrder(Order data) {
    toastInfo('立即支付');
  }

  /// 待发报价的需要发报价
  _deliverOrder(Order data) async {
    try {
      Openapi openApi = Openapi(
          dio: Dio(BaseOptions(
            baseUrl: ApiConfig.baseURL,
            connectTimeout: 10000,
            receiveTimeout: 10000,
          )),
          basePathOverride:
          ApiConfig.baseURL,
          interceptors: [cookieManager]);
      final api = openApi.getMarketApi();
      Response<PackBool> resp = await api.confirmTrade(
        confirmTrade: ConfirmTrade((b) => b..orderId = data.orderId),
      );
      Navigator.pop(context, false);
      if (resp.statusCode == 200 &&
          resp.data!.code == 0 &&
          resp.data!.data == true) {
        AppDialog(
          title: '报价发送成功',
          contentWidgets: [
            const Center(
              child: Text(
                '请等待卖家回应报价，后续无需再确认。',
                textAlign: TextAlign.center,
              ),
            )
          ],
          actions: [
            AppDialogAction.cancel(
              title: '关闭',
              onTap: () {
                Navigator.pop(context, false);
              },
            ),
          ],
        ).present(context).then(
              (v) => Flog('你点击了$v'),
        );
      } else {
        _presentConfigBuyErrDialog(context, "请稍后重试");
      }
    } catch (e) {
      Navigator.pop(context, false);
      _presentConfigBuyErrDialog(context, "请稍后重试");
    }
  }

  /*
  展示购买错误信息
  title 自定义标题信息
   */
  _presentConfigBuyErrDialog(BuildContext context, String? title) {
    AppDialog(
      title: '购买失败',
      contentWidgets: [
        if (title != null)
          Center(
            child: Text(
              title,
              textAlign: TextAlign.center,
            ),
          )
      ],
      delayed: AppDialog.defaultDelay,
      actions: [
        AppDialogAction.confirm(
          title: '确定',
          onTap: () {
            Navigator.pop(context, false);
          },
        ),
      ],
    ).present(context);
  }

  /// 待接收报价的需要接收报价
  /// TODO: 求购流程
  _receiveOrder(Order data) async {
    var _userModel = Provider.of<UserModel>(context, listen: false);
    String title = "STEAM";
    String? token = await _userModel.getToken();
    String url =
        "https://steamcommunity.com/tradeoffer/" + data.tradeOfferId.toString();
    url = Uri.encodeComponent(url);
    Navigator.push(
        context,
        PageRouteBuilder(
          opaque: false, // set to false
          pageBuilder: (_, __, ___) =>
              WebViewPage(token, title, url, SteamUtils.getSteamCookies()),
        )).then((data) async {
      // 返回时再次尝试获取
      if (data == "refresh") {}
    });
  }
}

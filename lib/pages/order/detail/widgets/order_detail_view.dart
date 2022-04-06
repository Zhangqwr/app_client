import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/order/detail/widgets/order_props.dart';
import 'package:cs2go_app/pages/order/order_extension.dart';
import 'package:cs2go_app/pages/stocks/widgets/safe_area_bar.dart';
import 'package:cs2go_app/utils/debounce_throttle.dart';
import 'package:cs2go_app/utils/exceptions/operation_exception.dart';
import 'package:cs2go_app/utils/extension_context_loading.dart';
import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/state_future_builder.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:cs2go_app/widgets/webview_page.dart';
import 'package:cs2go_app/widgets/yellow_button.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

import '../../../../utils/flutter_log.dart';
import '../../../../widgets/dialog/app_dialog.dart';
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
    final response = await BaseNetWork.instance.openapi
        .getOrderApi()
        .orderInfo(orderId: widget.orderId);
    if (!response.isSuccess) {
      throw response.statusMessage ?? S.current.unknownError;
    }
    if (response.data!.code != 0) {
      throw response.data!.msg ?? S.current.unknownError;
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
          context: context,
          showText: error.toString().substring(0, 200),
          onTap: () {
            setState(() {
              _future = _reloadOrder();
            });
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
              data.isWaitingCheck
                  ? BtnCustomWidget(
                      title: S.current.pleaseWaitOfferCheck,
                      titleColor: AppColors.loginTextDisableColor,
                      backgroundColor: AppColors.disableColor,
                    )
                  : YellowButtonWidget(
                      text: data.getTips().action ?? '',
                      onPressed: debounce(() {
                        if (data.isTokenConforming) {
                          _confirmToken(data);
                        } else if (data.isWaitingReceive) {
                          _receiveOrder(data);
                        } else if (data.isWaitingSend) {
                          _deliverOrder(data);
                        } else if (data.isWaitingPay) {
                          _payOrder(data);
                        }
                      }),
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
    context.showLoading();
    try {
      final resp =
          await BaseNetWork.instance.openapi.getMarketApi().confirmTrade(
                confirmTrade: ConfirmTrade((b) => b..orderId = data.orderId),
              );
      bool needSendTradeOffer = resp.data!.data!.offerSentType == 2;
      if (needSendTradeOffer) {
        final response = await BaseNetWork.instance.openapi
            .getTradeOfferApi()
            .tradeOfferRequestByOrder(orderId: data.orderId, clientType: 2);
        if (!response.isSuccess) {
          throw S.current.unknownError;
        }
        if (response.data!.code != 0) {
          throw response.data!.msg ?? S.current.unknownError;
        }
        PackTradeOfferRequest? tradeOfferRequest = response.data;
        if (null != tradeOfferRequest && null != tradeOfferRequest.data) {
          List<String> orderIds = data.orderId.split(",");
          bool rs = await SteamUtils.sendSteamTradeOfferByRequest(
              orderIds, 1, tradeOfferRequest.data!);
          if (rs) {
            toastInfo(toBeginningOfSentenceCase(
                "${S.current.sendTradeOffer}${S.current.success}")!);
            context.router.pop();
          }
        }
      } else {
        if (resp.statusCode == 200 &&
            resp.data!.code == 0 &&
            resp.data!.data!.success) {
          AppDialog(
            title: S.current.sendOfferSuc,
            contentWidgets: [
              Center(
                child: Text(
                  S.current.sendOfferSucNotice,
                  textAlign: TextAlign.center,
                ),
              )
            ],
            actions: [
              AppDialogAction.cancel(
                title: S.current.close,
                onTap: () {
                  Navigator.pop(context, false);
                },
              ),
            ],
          ).present(context).then(
                (v) => Log.d('你点击了$v'),
              );
        } else {
          context.router.pop();
          toastInfo(resp.data!.msg ?? S.current.unknownError);
          return;
        }
      }
      // final valid = await RequirementResponseChecker.steam(
      //   context,
      //   response: resp,
      //   beforeProcessing: () {
      //     context.hideLoading();
      //   },
      // ).check();
      // if (!valid) {
      //   return;
      // }
      //
      // context.hideLoading();
      // if (!resp.isSuccess) {
      //   toastInfo(resp.statusMessage ?? S.current.unknownError);
      //   return;
      // }
      // if (resp.data!.code != 0) {
      //   toastInfo(resp.data!.msg ?? S.current.unknownError);
      //   return;
      // }

      // toastInfo(toBeginningOfSentenceCase("${S.current.sendTradeOffer}${S.current.success}")!);
      // context.router.pop();
    } on OperationException catch (e) {
      if (e.needSteamLogin) {
        SteamUtils.gotoSteamLogin(context);
      }
      toastInfo(e.msg);
    } catch (e) {
      if (e.toString().isNotEmpty) {
        toastInfo(e.toString());
      } else {
        toastInfo(toBeginningOfSentenceCase(
            "${S.current.sendTradeOffer}${S.current.fail},${S.current.pleaseRetry}!")!);
      }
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

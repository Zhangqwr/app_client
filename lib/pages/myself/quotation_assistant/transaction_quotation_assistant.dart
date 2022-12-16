import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/extensions/build_context.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/pages/browser/steam_info_page_result.dart';
import 'package:cs2go_app/pages/browser/steam_trade_offer_handler_page.dart';
import 'package:cs2go_app/pages/myself/quotation_assistant/model.dart';
import 'package:cs2go_app/pages/myself/quotation_assistant/quotation_assistant_item.dart';
import 'package:cs2go_app/pages/order/detail/widgets/join_steam_time.dart';
import 'package:cs2go_app/pages/order/mixin/buy_mixin.dart';
import 'package:cs2go_app/pages/order/order_extension.dart';
import 'package:cs2go_app/pages/order/order_service.dart';
import 'package:cs2go_app/pages/order/order_status_action_enum.dart';
import 'package:cs2go_app/pages/order/order_type.dart';
import 'package:cs2go_app/pages/stocks/widgets/safe_area_bar.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/routes/routes_setting.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/widgets/button/button.dart';
import 'package:cs2go_app/widgets/button/setting_button.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:cs2go_app/widgets/refresher.dart';
import 'package:cs2go_app/widgets/rich_text_builder.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:grouped_list/grouped_list.dart';
import 'package:openapi/openapi.dart';
import 'package:result_type/result_type.dart';
import 'package:rxdart/rxdart.dart';

import '../../../generated/l10n.dart';

enum GroupType { seller, buyer, expired }

int indexOfGroupType(GroupType type) {
  switch (type) {
    case GroupType.seller:
      return 0;
    case GroupType.buyer:
      return 1;
    case GroupType.expired:
      return 2;
  }
}

// 报价助手页面（通过机器人头像跳转进入；购买流程，出售方确认报价；求购流程，买家收货确认报价）
class TransactionQuotationAssistantPage extends StatefulWidget {
  const TransactionQuotationAssistantPage({Key? key}) : super(key: key);

  @override
  _TransactionQuotationAssistantPageState createState() =>
      _TransactionQuotationAssistantPageState();
}

class _TransactionQuotationAssistantPageState
    extends State<TransactionQuotationAssistantPage> with BuyMixin {
  late final _model = QuotationAssistantModel()..afterRefresh = _afterRefresh;

  /// 处理报价的结果
  final Map<String, Result<bool, Object>> _result = {};

  _afterRefresh() {
    _result.clear();

    setState(() {
      _enableProcessAll =
          _model.list.any((order) => order.isNeedsTradeOfferCenterHandle);
    });
  }

  GroupType _orderGroupType(Order order) {
    if (order.isFinished) {
      return GroupType.expired;
    } else if (order.isSeller) {
      return GroupType.seller;
    } else {
      return GroupType.buyer;
    }
  }

  String _groupTitleByOrder(Order order) {
    final type = _orderGroupType(order);
    switch (type) {
      case GroupType.buyer:
        return S.current.receiveGoodsOrder;
      case GroupType.seller:
        return S.current.sellGoodsOrder;
      case GroupType.expired:
        return S.current.orderExpiredOrFinished;
    }
  }

  int _countByOrder(Order order, {required List<Order> inOrders}) {
    return 0;
  }

  /// 需要处理的订单
  List<Order> get _ordersNeedsProcess {
    return _model.list
        .where((order) => _orderGroupType(order) != GroupType.expired)
        .toList(growable: false);
  }

  /// 需要收货
  List<Order> get _ordersNeedsReceive {
    return _model.list
        .where((order) => _orderGroupType(order) == GroupType.buyer)
        .toList(growable: false);
  }

  /// 需要发货
  List<Order> get _ordersNeedsSend {
    return _model.list
        .where((order) => _orderGroupType(order) == GroupType.seller)
        .toList(growable: false);
  }

  bool _enableProcessAll = false;
  final _processAllIndex = BehaviorSubject<int>.seeded(0);
  final _processAllProcessDialogActionTitle =
      BehaviorSubject<String>.seeded(S.current.abortAllTradeOfferProcessing);
  bool _processAllAborted = false;

  /// 处理所有
  _processAll({bool useServer = true}) async {
    /// 清理数据，以便开始新的一轮
    _result.clear();
    setState(() {});
    _processAllAborted = false;
    _processAllIndex.add(0);
    _processAllProcessDialogActionTitle
        .add(S.current.abortAllTradeOfferProcessing);

    /// 弹窗进度
    AppDialog(
      title: S.current.tradeOfferHandle,
      barrierDismissible: false,
      contentWidgets: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          child: StreamBuilder<int>(
            stream: _processAllIndex.stream,
            builder: (context, snap) {
              final data = snap.data;
              return RichTextBuilder.build(
                  "${S.current.tradeOffersProcessing} {${data == null ? "-" : "$data"}}/${_ordersNeedsProcess.length}");
            },
          ),
        )
      ],

      /// 处理报价流程会push一个透明的webview，暂时无法处理
      // actions: [
      //   AppDialogAction.cancel(
      //     dynamicTitle: _processAllProcessDialogActionTitle,
      //     onTap: () {
      //       if (_processAllAborted) {
      //         return;
      //       }
      //       _processAllAborted = true;
      //       _processAllProcessDialogActionTitle.value =
      //           S.current.abortTradeOfferPleaseWait;
      //     },
      //   ),
      // ],
    ).present(context);

    final finish = (bool success, {String? error}) {
      AppDialog.dismiss(context);
      if (!success) {
        if (error != null) {
          toastInfo(error);
        }
        return;
      }
      if (_ordersNeedsReceive.isNotEmpty) {
        toastInfo(S.current.tradeOfferHandledPleaseWaitUpdate);
      }
      if (_ordersNeedsSend.isNotEmpty) {
        _promptConfirmJoinTime();
      }
    };

    /// 开始处理
    _processAllIndex.add(0);
    final orders = _ordersNeedsProcess;

    /// 服务端处理
    if (useServer) {
      List<TradeOfferRequest>? reqs;
      try {
        /// 获取报价数据
        final resp = await BaseNetWork.instance.openapi
            .getTradeOfferApi()
            .tradeOfferProcessingOrders(
              requestByOrdersReq: RequestByOrdersReq(
                (it) => it
                  ..orderIds = orders.map((e) => e.orderId).join(",")
                  ..offerSentType = 2,
              ),
            );
        if (resp.data?.code != 0) {
          final checker = RequirementChecker.only(items: [
            RequirementItem.steamCookie,
          ]);
          final anyChecker = await checker.check(response: resp);
          finish(false,
              error: anyChecker == null
                  ? resp.data?.msg ?? S.current.unknownError
                  : null);
          if (anyChecker != null) {
            final ret = await anyChecker.process(context, null);
            if (anyChecker is SteamCookieChecker && ret is DialogPopValueOk) {
              final updated =
                  await context.router.pushNamed(RouteName.steamUpdateCookie);
              if (updated is SteamInfoPageSuccessResult) {
                return _processAll(useServer: useServer);
              }
            }
          }
          return;
        }
        reqs = resp.data?.data?.toList();
      } catch (e) {
        finish(false, error: e.asErrorString());
      }
      if (reqs == null) {
        return;
      }

      /// 传入的订单，接口未返回对应报价信息，认为处理成功
      final _orders = reqs.map((e) => e.orderId ?? "").toList(growable: false);
      orders
          .where((order) => _orders.indexWhere((e) => e == order.orderId) < 0)
          .forEach((element) {
        _result[element.orderId] = Success(true);
      });
      setState(() {});

      /// 逐个处理需要报价的报价
      for (var i = 0; i < reqs.length; ++i) {
        final request = reqs[i];
        final order = orders[i];
        try {
          await OrderService.sendOrderTradeOffer(
            orderId: request.orderId ?? order.orderId,
            metaData: request,
            isBuy: request.tradeOfferType == 1 ||
                order.typeEnum == OrderType.market,
          );
          _result[order.orderId] = Success(true);
        } catch (e) {
          _result[order.orderId] = Failure(e.asErrorString());
        }

        setState(() {});
        await Future.delayed(Duration(seconds: 2));
        if (_processAllAborted) {
          break;
        }
      }
      finish(true);
    } else {
      /// 客户端处理
      for (var i = 0; i < orders.length; ++i) {
        _processAllIndex.add(i + 1);
        final order = orders[i];
        if (!(_result[order.orderId] is Success)) {
          await _handleOrderAction(order);
        }
        setState(() {});
        // await Future.delayed(Duration(seconds: 1));
        if (_processAllAborted) {
          // await Future.delayed(Duration(seconds: 5));
          break;
        }
      }
      finish(true);
    }
  }

  _promptConfirmJoinTime() {
    AppDialog(
      contentWidgets: [
        AspectRatio(
          aspectRatio: 980.0 / 812.0,
          child: Container(
            height: 200,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(1)),
              image: DecorationImage(
                image: ExactAssetImage(
                    Assets.images.confirmAllTradeOfferJoinTime.path),
                fit: BoxFit.fill,
              ),
            ),
          ),
        ),
        Container(
          alignment: Alignment.centerLeft,
          child: Text(
            S.current.confirmSteamJoinTimeTip,
            style: TextStyle(
              fontSize: 13,
              color: AppColors.color666,
            ),
          ),
        )
      ],
      actions: [
        AppDialogAction.confirm(
          title: S.current.iSee,
          onTap: () {
            AppDialog.dismiss(context);
          },
        ),
      ],
    ).present(context);
  }

  /// 处理单个, 通过服务器
  _processOrderByServer(Order order) async {
    context.showLoading();
    try {
      final resp = await BaseNetWork.instance.openapi
          .getTradeOfferApi()
          .tradeOfferAccept(
            tradeOfferAcceptRequest: TradeOfferAcceptRequest(
                (it) => it.tradeOfferId = order.tradeOfferId),
          );
      context.hideLoading();
      if (resp.data?.code == 0) {
        _result[order.orderId] = Success(true);
        if (resp.data?.data?.isAccept == false &&
            resp.data?.data?.isNeedsConfirmation == false &&
            order.tradeOfferId != null) {
          context.router.push(RevealSteamURLPageRoute(
              url:
                  "https://steamcommunity.com/tradeoffer/${order.tradeOfferId}/"));
        }
        if (resp.data?.data?.isAccept == true) {
          toastInfo(S.current.tradeOfferHandledPleaseWaitUpdate);
        }
        if (resp.data?.data?.isNeedsConfirmation == true) {
          AppDialog(title: S.current.notification, contentWidgets: [
            Center(
              child: Text(
                S.current.pleaseGoSteamConfirmBuyersJoinTime,
                style: TextStyle(fontSize: 13),
              ),
            ),
            JoinSteamTime(
              isBuyer: order.isBuyer,
              time: order.buyerSteamTime,
            ),
          ], actions: [
            AppDialogAction.confirm(
              title: S.current.iSee,
              onTap: () {
                AppDialog.dismiss(context);
              },
            ),
          ]).present(context);
        }
      } else {
        final checker = RequirementChecker.only(items: [
          RequirementItem.steamCookie,
        ]);
        final anyChecker = await checker.check(response: resp);
        if (anyChecker != null) {
          final ret = await anyChecker.process(context, null);
          if (anyChecker is SteamCookieChecker && ret is DialogPopValueOk) {
            final updated =
                await context.router.pushNamed(RouteName.steamUpdateCookie);
            if (updated is SteamInfoPageSuccessResult) {
              return _processOrderByServer(order);
            }
          }
        }
        _result[order.orderId] =
            Failure(resp.data?.msg ?? S.current.unknownError);
      }
    } catch (e) {
      context.hideLoading();
      _result[order.orderId] = Failure(e.asErrorString());
    }
    setState(() {});
  }

  Future<bool?> _handleOrderAction(Order order) async {
    // if (_result[order.orderId] != null) {
    //   return;
    // }
    final tips = order.getTips();
    final action = tips.action;
    if (action == null) {
      return null;
    }
    try {
      switch (action) {
        case OrderStatusActionType.sendTradeOffer:
          return _sendTradeOffer(order);
        case OrderStatusActionType.confirmTradeOffer:
          final ret = await _confirmTradeOffer(order);
          if (ret != null) {
            _result[order.orderId] = ret;
          } else {
            _result.remove(order.orderId);
          }
          return ret == null
              ? null
              : ret.isFailure
                  ? false
                  : true;
        case OrderStatusActionType.none:
        case OrderStatusActionType.fillInfo:
        case OrderStatusActionType.continueToPay:
        case OrderStatusActionType.confirmToken:
        case OrderStatusActionType.cancelOrder:
          return null;
      }
    } catch (e) {
      _result[order.orderId] = Failure(e);
      return false;
    }
  }

  Future<bool> _sendTradeOffer(Order order) async {
    /// 检查是否需要客户端发送
    bool needsSendTradeOffer =
        await OrderService.getOrderTradeOfferSender(order.orderId) ==
            OrderTradeOfferSender.client;

    /// 服务器返回不需要客户端发送报价，直接提示成功
    if (!needsSendTradeOffer) {
      return true;
    }

    /// 获取发送报价需要的数据
    TradeOfferRequest? tradeOfferRequest =
        await OrderService.prepareSendingTradeOffer(order.orderId);

    /// 开始发送报价
    final success = await OrderService.sendOrderTradeOffer(
      orderId: order.orderId,
      metaData: tradeOfferRequest,
      isBuy: order.isBuyer,
    );
    return success;
  }

  Future<Result<bool, Object>?> _confirmTradeOffer(Order order) async {
    final tradeOfferId = order.tradeOfferId;
    if (tradeOfferId == null) {
      return null;
    }

    final url = "https://steamcommunity.com/tradeoffer/${order.tradeOfferId}/";
    // final ret =
    // await context.router.push(
    //   SteamTradeOfferHandlerPageRoute(
    //     url: url,
    //     visible: true,
    //     title: "Steam",
    //   ),
    // );
    final ret = await NavigatorUtils.pushTransparentPage(
      context: context,
      page: SteamTradeOfferHandlerPage(url: url, visible: false),
    );
    if (ret == null) {
      return null;
    }
    if (ret is Success) {
      return Success(true);
    }

    /// 需要登陆的，让用户登陆，登陆成功后继续处理报价
    if (ret is Failure) {
      if (ret.value == SteamTradeOfferHandlerFail.unauthorized) {
        final login = await context.router.push(SteamCookieUpdatePageRoute());
        if (login != null && login is SteamInfoPageSuccessResult) {
          return _confirmTradeOffer(order);
        }
      }

      /// 错误字符串，直接显示
      else if (ret.value is String) {
        return Failure(ret.value as String);
      }
    }
    Log.e(
        "handle trade offer for order(orderId: ${order.orderId}) finished with UNKNOWN RESULT");
    return Failure("UNKNOWN RESULT");
  }

  @override
  Widget build(BuildContext context) {
    RenderObjectWidget;
    return Scaffold(
      appBar: AppBar(
        leading: const CustomBackButton(),
        title: Text(S.current.quotationAssistant),
        actions: [
          SettingButton(
            onPressed: () => NavigatorUtils.pushNamed(
                context, SettingRouteNames.autoReceiveSetting),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: AppColors.fromHex("#FFE9DB"),
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            alignment: Alignment.centerLeft,
            child: Text(
              "${S.current.tradeOfferCenterTip1}\n${S.current.tradeOfferCenterTip2}",
              style:
                  TextStyle(fontSize: 10, color: AppColors.fromHex("#FF6B10")),
            ),
          ),
          Expanded(
            child: Refresher<Order, QuotationAssistantModel>(
              model: _model,
              builder: (BuildContext context, QuotationAssistantModel model) {
                return GroupedListView<Order, GroupType>(
                  elements: model.list,
                  groupBy: _orderGroupType,
                  floatingHeader: true,
                  sort: true,
                  itemComparator: (left, right) {
                    final diff = left.createTime.millisecondsSinceEpoch -
                        right.createTime.millisecondsSinceEpoch;
                    return diff > 0
                        ? 1
                        : diff < 0
                            ? -1
                            : 0;
                  },
                  groupComparator: (left, right) {
                    final diff =
                        indexOfGroupType(left) - indexOfGroupType(right);
                    return diff > 0
                        ? 1
                        : diff < 0
                            ? -1
                            : 0;
                  },
                  itemBuilder: (context, order) {
                    return QuotationAssistantItem(
                      item: order,
                      action: _processOrderByServer,
                      // footer: _buildResult(order),
                    );
                  },
                  groupHeaderBuilder: (order) {
                    return Container(
                      height: 40,
                      padding: EdgeInsets.only(left: 15, right: 15),
                      alignment: Alignment.centerLeft,
                      child: Text(
                        _groupTitleByOrder(order),
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.color333,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  },
                  separator: Container(
                    color: Colors.white,
                    height: 1,
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    child: Divider(
                      height: 1,
                      color: AppColors.appBackground,
                    ),
                  ),
                );
              },
            ),
          ),
          SafeAreaBar(
            children: [
              Divider(
                height: 1,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 6),
                child: AppButton.positive(
                  enabled: _enableProcessAll,
                  height: 40,
                  text: S.current.autoProcessAllTradeOffer,
                  alignment: Alignment.center,
                  onPressed: _processAll,
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget? _buildResult(Order order) {
    final result = _result[order.orderId];
    if (result == null) {
      return null;
    }
    Widget? child;
    if (result.isSuccess) {
      child = Text(
        S.current.success,
        style: TextStyle(
          fontSize: 12,
          color: AppColors.okGreen,
        ),
      );
    } else if (result.isFailure) {
      child = Text(
        result.failure.toString(),
        style: TextStyle(
          fontSize: 12,
          color: AppColors.alarmRed,
        ),
      );
    } else {
      child = Text("UNKNOWN RESULT");
    }
    return Container(
      margin: EdgeInsets.only(top: 5),
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 3),
      alignment: Alignment.centerLeft,
      color: result.isFailure ? AppColors.alarmRedBg : null,
      child: child,
    );
  }
}

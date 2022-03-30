import 'dart:async';

import 'package:built_collection/built_collection.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/api/server_error_code.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/events/want_creation_event.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/config_store.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/level_details/widgets/ready_want_page.dart';
import 'package:cs2go_app/pages/stocks/model/steam_inventory_wrapper.dart';
import 'package:cs2go_app/pages/want/want_tabs.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/calculator.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/exceptions/operation_exception.dart';
import 'package:cs2go_app/utils/extension_context_loading.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_simple_cover.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/modal_bottom_sheet.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:cs2go_app/widgets/yellow_button.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:rxdart/subjects.dart';

class WantToBuyModel extends ViewStateRefreshListModel<Wanted> {
  int? itemId;

  WantToBuyModel({this.itemId});

  @override
  Future<List<Wanted>> loadData({int pageNum = 1}) async {
    final api = getOpenapi().getWantedApi();
    Response<PageWanted> resp = await api.openWanted(itemId: itemId, size: 10);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.toList();
    }
    return [];
  }
}

class WantToBuy extends StatefulWidget {
  const WantToBuy(
      {Key? key, required this.itemId, required this.marketHashName})
      : super(key: key);

  final int itemId;

  final String marketHashName;

  @override
  _WantToBuyState createState() => _WantToBuyState();
}

class _WantToBuyState extends State<WantToBuy> {
  late WantToBuyModel _model;

  late Timer _timer;
  int _countdownTime = 3;

  final _downDisable = BehaviorSubject<bool>.seeded(false);
  final _actionTitleDown =
      BehaviorSubject<String>.seeded('${S.current.commonBtnTitleSure}（3）');

  /// 监听求购成功放回详情的操作
  late final StreamSubscription<WantCreationEvent> refreshWantList;

  @override
  void initState() {
    super.initState();
    refreshWantList = eventBusUtil.on((event) async {
      _model.refresh();
    });

    _model = WantToBuyModel(itemId: widget.itemId);
  }

  @override
  void dispose() {
    super.dispose();
    refreshWantList.cancel();
  }

  @override
  void didUpdateWidget(covariant WantToBuy oldWidget) {
    super.didUpdateWidget(oldWidget);

    // 监听父组件的数据变化，响应刷新
    if (_model.itemId != widget.itemId) {
      _model.itemId = widget.itemId;
      _model.list.clear();
      _model.initData();
    }
  }

  _presentConformSellDialog(List<SteamInventoryWrapper> selected, Wanted item) {
    AppDialog(
      barrierDismissible: false,
      title: S.current.confirmProvide,
      delayed: AppDialog.defaultDelay,
      contentWidgets: [
        AppDialogStatisticItem(
          title: S.current.number,
          detail: '{${selected.length}} ${S.current.piece}',
        ),
        AppDialogStatisticItem(
          title:
              '${S.current.serviceCharge}（${ConfigStore.instance.sellRateByPercent}）',
          detail:
              '{${Calculator.calcSellFee(selected.map((e) => e.price).toList()).stringValue}} ${S.current.monetaryUnit}',
        ),
        AppDialogStatisticItem(
          title: S.current.realIncome,
          detail:
              '{${Calculator.calcSellEarnings(selected.map((e) => e.price).toList()).stringValue}} ${S.current.monetaryUnit}',
        ),
      ],
      actions: [
        AppDialogAction.cancel(
          title: S.current.commonBtnTitleCancel,
          onTap: () {
            Navigator.pop(context, false);
          },
        ),
        AppDialogAction.confirm(
          title: S.current.confirmProvide,
          onTap: () async {
            context.showLoading();
            try {
              final api = getOpenapi().getWantedApi();
              Response<PackListStr> resp = await api.supplyWanted(
                wantedSupplyParams: WantedSupplyParams(
                  (b) => b
                    ..appId = 730
                    ..wantedId = item.id
                    ..assets = ListBuilder<int>(selected.map((e) => e.assetId)),
                ),
              );
              if (!resp.isSuccess) {
                toastInfo(resp.statusMessage ?? S.current.unknownError);
                context.hideLoading();
                return;
              }
              // 进入前端发报价流程
              List<String> orderIds = resp.data!.data!.toList();

              final response = await getOpenapi()
                  .getTradeOfferApi()
                  .tradeOfferRequestByOrder(
                      orderId: orderIds.join(","), clientType: 2);
              if (!response.isSuccess) {
                throw response.statusMessage.toString();
              }
              if (response.data!.code != 0) {
                throw response.data!.msg.toString();
              }
              PackTradeOfferRequest? tradeOfferRequest = response.data;
              if (null != tradeOfferRequest && null != tradeOfferRequest.data) {
                bool rs = await SteamUtils.sendSteamTradeOfferByRequest(
                    orderIds,2, tradeOfferRequest.data!);
                if (rs) {
                  context.hideLoading();
                  Navigator.pop(context, false);
                  steamTokenConfirm(selected, item, resp.data!.data);
                }
              }
              context.hideLoading();
            } on OperationException catch (e) {
              if (e.needSteamLogin) {
                SteamUtils.gotoSteamLogin(context);
              }
              toastInfo(e.msg);
            } catch (e) {
              context.hideLoading();
              AppDialog(
                titleWidget: Center(
                  child: Text(
                    S.current.supplyError,
                    style: const TextStyle(
                      color: AppColors.alarmRed,
                    ),
                  ),
                ),
                contentWidgets: [
                  Center(
                    child: Text(
                      e.toString(),
                      textAlign: TextAlign.center,
                    ),
                  )
                ],
                actions: [
                  AppDialogAction.confirm(
                    title: S.current.commonBtnTitleSure,
                    onTap: () async {
                      Navigator.pop(context, false);
                    },
                  ),
                ],
              ).present(context);
            }finally {
              context.hideLoading();
            }
          },
        ),
      ],
    ).present(context);
  }

  steamTokenConfirm(
      List<SteamInventoryWrapper> selected, Wanted item, successesNumber) {
    /// 如果没有成功的直接报供应失败
    /// 否着前往Steam令牌确认
    if (successesNumber == 0) {
      AppDialog(
        titleWidget: Center(
          child: Text(
            S.current.supplyError,
            style: const TextStyle(
              color: AppColors.alarmRed,
            ),
          ),
        ),
        contentWidgets: [
          Center(
            child: Text(
              S.current.toSellOrderLookFailReason,
              textAlign: TextAlign.center,
            ),
          )
        ],
        actions: [
          AppDialogAction.cancel(
            title: S.current.commonBtnTitleCancel,
            onTap: () {
              Navigator.pop(context, false);
            },
          ),
          AppDialogAction.confirm(
            title: S.current.lookOrder,
            onTap: () async {
              Navigator.pop(context, false);
              NavigatorUtils.pushNamed(context, RouteName.saleRecord);
            },
          ),
        ],
      ).present(context);
    } else {
      startCountdownTimer();
      AppDialog(
        barrierDismissible: false,
        title: S.current.toSteamConfirm,
        delayed: AppDialog.defaultDelay,
        contentWidgets: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(S.current.sendSucAndThirtyMinutesToConfirm),

              /// 供应的物品和供应成功的物品数量不一样的时候，提示失败和成功数量
              /// 否着直接成功
              selected.length.toString() != successesNumber.toString()
                  ? Padding(
                      padding: const EdgeInsets.only(top: 15.0, bottom: 15.0),
                      child: Column(
                        children: [
                          RichText(
                            text: TextSpan(
                              text: '${S.current.supplySuc}：',
                              style: const TextStyle(color: Color(0xff333333)),
                              children: [
                                TextSpan(
                                  text: '$successesNumber ',
                                  style: const TextStyle(
                                    color: AppColors.primaryYellow,
                                  ),
                                ),
                                TextSpan(
                                  text: S.current.piece,
                                ),
                              ],
                            ),
                          ),
                          RichText(
                            text: TextSpan(
                              text: '${S.current.supplyError}：',
                              style: const TextStyle(color: Color(0xff333333)),
                              children: [
                                TextSpan(
                                  text:
                                      '${selected.length - int.parse(successesNumber.toString())} ',
                                  style: const TextStyle(
                                    color: AppColors.alarmRed,
                                  ),
                                ),
                                TextSpan(
                                  text: S.current.piece,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                  : const Padding(
                      padding: EdgeInsets.only(
                        top: 15.0,
                        bottom: 15.0,
                      ),
                    ),
              Text(S.current.checkBuyerMsgAndWaitBuyerReceive),
              RichText(
                text: TextSpan(
                  text: S.current.otherPartyJoinSteamTime,
                  style: const TextStyle(color: Color(0xff333333)),
                  // children: [
                  //   // TextSpan(
                  //   //   text: '${item.buyerSteamCreateTime}',
                  //   //   style: const TextStyle(
                  //   //     color: AppColors.primaryYellow,
                  //   //   ),
                  //   // ),
                  // ],
                ),
              ),
            ],
          ),
        ],
        actions: [
          AppDialogAction.confirm(
            onTap: () async {
              Navigator.pop(context, false);
            },
            dynamicTitle: _actionTitleDown,
            enabled: _downDisable,
          ),
        ],
      ).present(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Scaffold(
            backgroundColor: AppColors.colorFFF,
            body: ProviderWidget<WantToBuyModel>(
              builder: buildBody,
              model: _model,
              onModelReady: (model) => model.initData(),
              autoDispose: true,
              child: buildBody(context, _model, null),
            ),
          ),
        )
      ],
    );
  }

  Widget buildBody(BuildContext context, WantToBuyModel _model, Widget? child) {
    return CustomRefreshListWidget(
      productRealWidget: () {
        return ListView.separated(
          padding: const EdgeInsets.all(10.0),
          itemCount: _model.list.length,
          separatorBuilder: (context, index) => const Divider(
            height: 1,
          ),
          itemBuilder: (context, index) {
            Wanted item = _model.list[index];
            return buildNode(context, item);
          },
        );
      },
      itemCount: _model.list.length,
      stateModel: _model,
      controller: _model.refreshController,
      onRefresh: _model.refresh,
      onLoading: _model.loadMore,
    );
  }

  Widget buildNode(BuildContext context, Wanted item) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Row(
              children: [
                // 物品图
                SizedBox(
                  height: 74,
                  width: 103,
                  child: AccessorySimpleCover(
                    url: SteamUtils.buildImage(
                      withToken: item.itemIcon ?? item.itemIcon ?? '',
                    ),
                    rarityColor: item.item?.rarity,
                    borderRadius: const BorderRadius.all(Radius.circular(6)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Text(
                          item.unitPrice.toString().toMoneyAsSymbol(),
                          style: const TextStyle(
                            color: Color(0xFFFFBB34),
                            fontSize: 17,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
            Row(
              children: [
                Text(
                  'x ${item.remainNum.toString()}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 15),
                  child: myOperatingState(
                    item.accountId,
                    item,
                  ),
                ),
              ],
            )
          ],
        ),
        // 分割线
        const Divider(height: 26, thickness: 0.4),
      ],
    );
  }

  /// 物品状态
  Widget myOperatingState(int? accountId, Wanted item) {
    var _userModel = Provider.of<UserModel>(context).isMe(accountId);
    if (!_userModel) {
      return YellowButtonWidget(
        text: S.current.commonBtnTitleSupply,
        width: 50,
        height: 30,
        onPressed: () async {
          bool valid = await RequirementLocalChecker.only(context, items: [
            RequirementItem.login,
            RequirementItem.account,
            RequirementItem.offer,
          ]).check();
          if (!valid) {
            return;
          }
          ModalBottomSheet(
            heightFactor: 0.8,
            builder: (BuildContext context) => ReadyWantPage(
              item: item,
              marketHashName: widget.marketHashName,
              onFinished: (items) {
                if (items == null) {
                  toastInfo(S.current.selectSupplyGoods);
                  return;
                }
                Navigator.pop(context);
                _presentConformSellDialog(items, item);
              },
            ),
          ).present(context);
        },
      );
    } else {
      return YellowButtonWidget(
        text: S.current.commonBtnTitleTermination,
        width: 50,
        height: 30,
        textColor: '#FFFFFF',
        backgroundColor: '#F4443E',
        onPressed: () async {
          bool valid = await RequirementLocalChecker.exclude(context,
              items: [RequirementItem.shop]).check();
          if (!valid) {
            return;
          }
          AppDialog(
            title: S.current.terminationWant,
            contentWidgets: [
              Center(
                  child: Column(children: [
                Text(S.current.endWantingToolTips(
                    item.totalNum ?? 0, item.finishNum ?? 0)),
                RichText(
                    text: TextSpan(
                        text: S.of(context).estimatedUnfreezingBalance,
                        style: const TextStyle(color: Color(0xff333333)),
                        children: [
                      TextSpan(
                          text:
                              '${(item.unitPrice ?? 0) * (item.remainNum ?? 0)}'
                                  .toMoneyAsSymbol(),
                          style:
                              const TextStyle(color: AppColors.primaryYellow)),
                    ]))
              ]))
            ],
            actions: [
              AppDialogAction.cancel(
                title: S.of(context).commonBtnTitleBack,
                onTap: () {
                  Navigator.pop(context, false);
                },
              ),
              AppDialogAction.confirm(
                title: S.of(context).confirmTermination,
                onTap: () async {
                  // 确认终止
                  final api = getOpenapi().getWantedApi();
                  Response<PackBool> resp = await api.cancelWanted(
                    wantedCancelParams:
                        WantedCancelParams((b) => b..wantedId = item.id),
                  );
                  if (resp.statusCode == 200 && resp.data!.code == 0) {
                    toastInfo(S.of(context).wantHadEndBalanceHadThaw);
                    Navigator.pop(context, false);
                    _model.refresh();
                  }
                  if (resp.data!.code == ServerErrorCode.wantBuyHand) {
                    Navigator.pop(context, false);
                    AppDialog(
                      title: S.of(context).terminationWant,
                      contentWidgets: [
                        Center(
                          child: Text(
                            S.of(context).hadWantingNoNewWanting,
                            textAlign: TextAlign.center,
                          ),
                        )
                      ],
                      actions: [
                        AppDialogAction.cancel(
                          title: S.of(context).commonBtnTitleSure,
                          onTap: () {
                            Navigator.pop(context, false);
                          },
                        ),
                        AppDialogAction.confirm(
                          title: S.of(context).lookWant,
                          onTap: () {
                            Navigator.pop(context, false);
                            final route = WantTabsPageRoute(
                                defaultTab: WantTabsPageTab.launch);
                            NavigatorUtils.push(context, route);
                          },
                        ),
                      ],
                    ).present(context);
                  }
                },
              ),
            ],
          ).present(context);
        },
      );
    }
  }

  void startCountdownTimer() {
    ///重置数据
    _model.refresh();
    _countdownTime = 3;
    _downDisable.add(false);
    _actionTitleDown.add('${S.of(context).commonBtnTitleSure}（3）');
    const oneSec = Duration(seconds: 1);
    // ignore: prefer_function_declarations_over_variables
    var callback = (timer) => {
          setState(() {
            if (_countdownTime <= 1) {
              _timer.cancel();
              _actionTitleDown.add(S.of(context).commonBtnTitleSure);
              _downDisable.add(true);
            } else {
              _countdownTime = _countdownTime - 1;
              _actionTitleDown.add('${S.of(context).commonBtnTitleSure}（' +
                  _countdownTime.toString() +
                  '）');
            }
          })
        };

    _timer = Timer.periodic(oneSec, callback);
  }
}

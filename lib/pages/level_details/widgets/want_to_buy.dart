import 'dart:async';

import 'package:built_collection/built_collection.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/dialogs/want_offer_confirm_dialog.dart';
import 'package:cs2go_app/dialogs/want_offer_confirm_token_dialog.dart';
import 'package:cs2go_app/dialogs/want_offer_fail_dialog.dart';
import 'package:cs2go_app/events/want_creation_event.dart';
import 'package:cs2go_app/events/want_not_exist_event.dart';
import 'package:cs2go_app/events/want_offer_success_event.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/level_details/widgets/ready_want_page.dart';
import 'package:cs2go_app/pages/want/want_terminal_mixin.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/extension_context_loading.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_simple_cover.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:cs2go_app/widgets/modal_bottom_sheet.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:cs2go_app/widgets/yellow_button.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:rxdart/subjects.dart';

class WantToBuyModel extends ViewStateRefreshListModel<Wanted> {
  String marketHashName;

  WantToBuyModel({required this.marketHashName});

  @override
  Future<List<Wanted>> loadData({int pageNum = 1}) async {
    final api = BaseNetWork.instance.openapi.getWantedApi();
    Response<PageWanted> resp =
        await api.openWanted(marketHashName: marketHashName, size: 10);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.toList();
    }
    return [];
  }
}

/// 求购列表子页面
class WantToBuy extends StatefulWidget {
  const WantToBuy({Key? key, required this.marketHashName}) : super(key: key);

  final String marketHashName;

  @override
  _WantToBuyState createState() => _WantToBuyState();
}

class _WantToBuyState extends State<WantToBuy> with WantTerminalMixin {
  late WantToBuyModel _model;

  late Timer _timer;
  int _countdownTime = 3;

  final _downDisable = BehaviorSubject<bool>.seeded(false);
  final _actionTitleDown =
      BehaviorSubject<String>.seeded('${S.current.commonBtnTitleSure}（3）');

  /// 监听求购成功放回详情的操作
  StreamSubscription<WantCreationEvent>? _wantCreationSubscription;
  StreamSubscription<WantNotExistEvent>? _wantNotExistSubscription;
  StreamSubscription<WantOfferSuccessEvent>? _wantOfferSuccessSubscription;

  @override
  void initState() {
    super.initState();
    _wantCreationSubscription = eventBusUtil.on((event) async {
      _model.refresh();
    });
    _wantNotExistSubscription = eventBusUtil.on<WantNotExistEvent>((e) {
      _model.refresh();
    });
    _wantOfferSuccessSubscription = eventBusUtil.on<WantOfferSuccessEvent>((e) {
      setState(() {
        _model.refresh();
      });
    });

    _model = WantToBuyModel(marketHashName: widget.marketHashName);
  }

  @override
  void dispose() {
    super.dispose();
    _wantCreationSubscription?.cancel();
    _wantNotExistSubscription?.cancel();
    _wantOfferSuccessSubscription?.cancel();
  }

  @override
  void didUpdateWidget(covariant WantToBuy oldWidget) {
    super.didUpdateWidget(oldWidget);

    // 监听父组件的数据变化，响应刷新
    if (_model.marketHashName != widget.marketHashName) {
      _model.marketHashName = widget.marketHashName;
      _model.list.clear();
      _model.initData();
    }
  }

  /// 供应流程
  _startOfferTransaction(Wanted item) async {
    /// 前置条件
    final checker = RequirementChecker.only(items: [
      RequirementItem.account,
      RequirementItem.offer,
    ]);
    final anyChecker = await checker.check();
    if (anyChecker != null) {
      anyChecker.process(context);
      return;
    }

    ModalBottomSheet(
      heightFactor: 0.8,
      builder: (BuildContext sheetContext) => ReadyWantPage(
        item: item,
        marketHashName: widget.marketHashName,
        onFinished: (items) async {
          if (items == null) {
            toastInfo(S.current.selectSupplyGoods);
            return;
          }
          ModalBottomSheet.dismiss(sheetContext);

          final confirm =
              await presentWantOfferConfirmDialog(context, selected: items);
          if (confirm == null || confirm == false) {
            return;
          }

          context.showLoading();
          try {
            /// 向服务器确认供应. 返回成功的订单id以及物品id
            final offerResp =
                await BaseNetWork.instance.openapi.getWantedApi().supplyWanted(
                      wantedSupplyParams: WantedSupplyParams(
                        (b) => b
                          ..wantedId = item.id
                          ..appAssets =
                              ListBuilder<String>(items.map((e) => e.appAsset)),
                      ),
                    );

            if (offerResp.data!.code != 0) {
              context.hideLoading();

              /// 前置条件
              final checker = RequirementChecker.only(items: [
                RequirementItem.account,
                RequirementItem.offer,
                RequirementItem.steamCookie,
                RequirementItem.steamApiKey,
                RequirementItem.steamInventoryPublic,
                RequirementItem.wantNotExist,
              ]);
              final anyChecker = await checker.check(response: offerResp);
              if (anyChecker != null) {
                anyChecker.process(context);
                return;
              }
              toastInfo(offerResp.data!.msg ?? S.current.unknownError);
              return;
            }

            /// 进入前端发报价流程
            /// 获取报价所需信息
            List<String> orderIds =
                offerResp.data!.data!.orderIds?.toList() ?? [];
            final response = await BaseNetWork.instance.openapi
                .getTradeOfferApi()
                .tradeOfferRequestByOrder(
                    orderId: orderIds.join(","), clientType: 2);

            if (response.data!.code != 0) {
              context.hideLoading();
              toastInfo(response.data!.msg ?? S.current.unknownError);
              return;
            }

            /// 发送报价
            bool rs = await SteamUtils.sendSteamTradeOfferByRequest(
                orderIds, 2, response.data!.data!);
            context.hideLoading();
            if (rs) {
              eventBusUtil.emit(WantOfferSuccessEvent());
              presentSteamConfirmTokenDialog(context,
                  total: items.length,
                  success: offerResp.data!.data!.succAppAssets?.length ?? 0);
            } else {
              presentWantOfferFailDialog(context);
            }
          } catch (e) {
            context.hideLoading();
            presentWantOfferFailDialog(context, message: e.toString());
          }
        },
      ),
    ).present(context);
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
                  height: 60,
                  width: 87,
                  child: AccessorySimpleCover(
                    url: SteamUtils.buildImage(
                      withToken: item.itemIcon ?? item.itemIcon ?? '',
                    ),
                    rarityColor: item.item?.rarity,
                    borderRadius: const BorderRadius.all(Radius.circular(4)),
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
                          item.unitPrice.toString().insertSymbolAtStart(),
                          style: const TextStyle(
                            color: AppColors.primaryYellow,
                            fontSize: 13,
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
                    fontSize: 12,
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
        onPressed: () {
          _startOfferTransaction(item);
        },
      );
    } else {
      return YellowButtonWidget(
        text: S.current.commonBtnTitleTermination,
        width: 50,
        height: 30,
        textColor: '#FFFFFF',
        backgroundColor: '#F4443E',
        onPressed: () {
          terminalWant(item);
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

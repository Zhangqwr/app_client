import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/business_type.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/dialogs/auto_receive_goods_dialog.dart';
import 'package:cs2go_app/dialogs/want_creation_confirm_dialog.dart';
import 'package:cs2go_app/events/want_creation_event.dart';
import 'package:cs2go_app/extensions/build_context.dart';
import 'package:cs2go_app/extensions/num.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/config_store.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/routes_wallet.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/payment_channel.dart';
import 'package:cs2go_app/utils/payment_utils.dart';
import 'package:cs2go_app/utils/perm_util.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:cs2go_app/widgets/getPriceShow.dart';
import 'package:cs2go_app/widgets/number_controller.dart';
import 'package:cs2go_app/widgets/text_field/price_text_field.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:openapi/openapi.dart';

/// 发起求购页面功能视图
class WantCreationProps extends StatefulWidget {
  final SteamItem? detailItem;

  const WantCreationProps({Key? key, required this.detailItem})
      : super(key: key);

  @override
  _WantCreationPropsState createState() => _WantCreationPropsState();
}

class _WantCreationPropsState extends State<WantCreationProps> {
  final _priceTextController = TextEditingController();
  final FocusNode _priceFocusNode = FocusNode();
  StateSetter? _stateSetter;

  /// 求购数量
  int _quantity = 1;

  onWantCreationClick() async {
    await context.hideKeyboard();
    presentWantCreationConfirmDialog(
      context,
      count: _quantity,
      price: double.parse(_priceTextController.text),
      onConfirm: startWantTransaction,
    );
  }

  /// 求购，点击支付操作
  void startWantTransaction() async {
    // 求购单价
    final unitPrice = double.parse(_priceTextController.text);
    // 求购总价
    final totalPrice = (unitPrice * _quantity).toStringAsCeilFixed(2);
    // 打点确认求购
    EventTrackerWant.clickWantLaunchConfirmBtn(
        hashName: widget.detailItem!.marketHashName ?? '',
        weaponType: widget.detailItem!.categoryType ?? '',
        pieces: _quantity,
        price: unitPrice);

    /// 条件校验
    final checker = RequirementChecker.only(items: [
      RequirementItem.account,
      RequirementItem.steamTradeLink,
    ]);
    final processor = await checker.check();
    if (processor != null) {
      processor.process(context, BusinessTypeEnum.want);
      // 上报求购失败
      EventTrackerWant.wantLaunchFail(reason: processor.eventTrackerReason);
      return;
    }

    /// 调起支付选择页面
    try {
      // 打点：调起支付
      EventTrackerBuy.payPanelShow(
          PageNameEnum.wantPage, totalPrice.toDoubleOr(0));
      openPaySelectView(
          context: context,
          amount: totalPrice,
          businessType: BusinessTypeEnum.want,
          payChannels: [
            PayChannel.balance,
            PayChannel.paySolution,
            PayChannel.paySolutionTrueMoney,
          ],
          onPay: (int payType, String payFunction, int paymentChannelId,
              Decimal money, Decimal fee, String currency) async {
            EventTrackerBuy.payPanelConfirm(
                PageNameEnum.wantPage, payFunction, totalPrice.toDoubleOr(0));
            try {
              /// 余额支付校验余额是否足够
              if (payFunction == "callBalancePay") {
                final balanceChecker =
                    BalanceChecker(required: totalPrice.toDoubleOr(0));
                final match = await balanceChecker.match();
                if (match) {
                  final ret = await balanceChecker.process(
                      context, BusinessTypeEnum.want);
                  // 上报求购失败
                  EventTrackerWant.wantLaunchFail(
                      reason: balanceChecker.eventTrackerReason);
                  if (ret is DialogPopValueNavigate) {
                    EventTrackerBuy.payPanelRecharge(PageNameEnum.wantPage);
                    context.router.pushNamed(WalletRouteNames.myWallet);
                  }
                  return;
                }
              }
              Navigator.of(context).pop();
              context.showLoading();
              final resp = await BaseNetWork.instance.openapi
                  .getWantedApi()
                  .publishWanted(
                    wantedPublishParams: WantedPublishParams((b) => b
                      ..marketHashName = widget.detailItem!.marketHashName
                      ..quantity = _quantity
                      ..unitPrice = unitPrice.toString()),
                  );
              context.hideLoading();

              /// TODO: 其他支付方式
              ///

              /// 条件校验
              final checker = RequirementChecker.only(items: [
                RequirementItem.account,
                RequirementItem.accessoryWantBuffer,
                RequirementItem.inventoryBuffer,
                RequirementItem.balance,
                RequirementItem.steamTradeLink,
                RequirementItem.steamInventoryPublic,
                RequirementItem.steamRegisterTime,
                RequirementItem.steamGuard,
              ]);
              final processor = await checker.check(response: resp);
              if (processor != null) {
                final ret =
                    await processor.process(context, BusinessTypeEnum.want);
                // 上报求购失败
                EventTrackerWant.wantLaunchFail(
                    reason: processor.eventTrackerReason);
                if (processor is BalanceChecker &&
                    ret is DialogPopValueNavigate) {
                  context.router.pushNamed(WalletRouteNames.myWallet);
                }
                return;
              }

              // 判断是否是成功
              if (resp.data!.code != 0 || resp.data!.data!.status != 1) {
                toastInfo(resp.data!.msg ?? S.current.unknownError);
                // 上报求购失败
                EventTrackerWant.wantLaunchFail(reason: 'net_error');
                return;
              }
              // 上报求购发起成功
              EventTrackerWant.wantLaunchSuccess();
              toastInfo(S.current.releaseWantSuc);
              eventBusUtil.emit(WantCreationEvent());
              final autoReceive =
                  await checkIfNeedsAutoReceiveGoodsTip(context);
              if (autoReceive == false) {
                // 没有打开通知权限，引导打开
                await PermUtil.guideOpenNoticeByReject(context);
              }
              Navigator.of(context).pop();
            } catch (e) {
              context.hideLoading();
              toastInfo(e.asErrorString());
            }
          });
    } catch (e) {
      toastInfo(e.asErrorString());
    }
  }

  // late String oldRouterName;

  @override
  void initState() {
    super.initState();
    _priceTextController.addListener(() {
      if (_stateSetter != null) {
        _stateSetter!(() {});
      }
    });
  }

  @override
  void dispose() {
    // oldRouterName = '';
    _priceTextController.dispose();
    _priceFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 最低售价 、 求购最高
        Container(
          margin: const EdgeInsets.only(left: 15, right: 15, bottom: 10),
          padding: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFFF3F4F4),
            borderRadius: BorderRadius.circular(3),
          ),
          child: Flex(
            direction: Axis.horizontal,
            children: [
              getShowPriceItem(
                prefixStr: S.current.minSellPrice,
                price: widget.detailItem?.localMinSellPrice,
              ),
              const SizedBox(
                width: 1,
                height: 15,
                child: DecoratedBox(
                  decoration: BoxDecoration(color: Color(0xFFE0E2E3)),
                ),
              ),
              getShowPriceItem(
                prefixStr: S.current.maxWantPrice,
                price: (widget.detailItem?.localMaxWantedPrice)! <= 0
                    ? widget.detailItem?.referencePrice
                    : widget.detailItem?.localMaxWantedPrice,
              ),
            ],
          ),
        ),
        // 分割线
        const Divider(height: 17, thickness: 7, color: Color(0xFFF6F8F8)),
        Container(
          margin: const EdgeInsets.only(left: 15, right: 15, top: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                S.current.wantUnitPrice,
                style: TextStyle(
                    color: AppColors.color333, fontSize: 26.customFit),
              ),
              Container(
                height: 28,
                margin: const EdgeInsets.only(top: 10),
                child: Row(
                  children: [
                    Text(
                      (widget.detailItem?.currencyLocal ??
                              defaultUserModel.currency())
                          .toCurrencySymbol(),
                      style: TextStyle(
                        color: AppColors.color000,
                        fontWeight: FontWeight.w600,
                        fontSize: 40.customFit,
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 5),
                        child: PriceTextField(
                          focusNode: _priceFocusNode,
                          editingController: _priceTextController,
                          builder: (BuildContext context,
                              TextEditingController? editingController,
                              TextInputType keyboardType,
                              List<TextInputFormatter> inputFormatters,
                              FocusNode focusNode) {
                            return TextField(
                              controller: editingController,
                              focusNode: focusNode,
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                              ),
                              inputFormatters: inputFormatters,
                              keyboardType: keyboardType,
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // 分割线
              const Divider(
                  height: 26, thickness: 1, color: AppColors.listingSplit),
              // 求购数量
              SizedBox(
                height: 34,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      S.current.wantNum,
                      style: TextStyle(
                          color: AppColors.color333, fontSize: 26.customFit),
                    ),
                    Row(
                      children: [
                        NumberControllerWidget(
                          defaultValue: 1,
                          onValueChanged: (int num) {
                            setState(() {
                              _priceFocusNode.unfocus();
                              _quantity = num;
                            });
                          },
                        )
                      ],
                    )
                  ],
                ),
              ),
              // 分割线
              const Divider(
                  height: 26, thickness: 1, color: AppColors.listingSplit),
              Container(
                margin: const EdgeInsets.only(top: 10),
                child: StatefulBuilder(
                  builder: (BuildContext context, StateSetter stateSetter) {
                    _stateSetter = stateSetter;
                    String showPrice = '';
                    if (_priceTextController.text.isNotEmpty) {
                      showPrice = (double.parse(_quantity.toString()) *
                              double.parse(_priceTextController.text))
                          .toStringAsFixed(2)
                          .insertSymbolAtStart();
                    }
                    return BtnCustomWidget(
                        minHeight: 84.customFit,
                        titleSize: 15,
                        titleColor: AppColors.colorFFF,
                        onPressed: _priceTextController.text.isEmpty
                            ? null
                            : onWantCreationClick,
                        title: '${S.current.pay}$showPrice');
                  },
                ),
              ),
              // 求购须知
              Padding(
                padding: const EdgeInsets.only(top: 30, bottom: 0),
                child: Text(
                  '${S.current.wantInstructions}：',
                  style: TextStyle(
                    fontSize: 26.customFit,
                    color: AppColors.color333,
                  ),
                ),
              ),
              RichText(
                text: TextSpan(
                  style: TextStyle(
                    fontSize: 22.customFit,
                    height: 2,
                    color: AppColors.color666,
                  ),
                  children: [
                    TextSpan(
                      text: S.current.wantNoticeFirst(
                        "${ConfigStore.instance.wantReceiveDeadlineByHour}",
                      ),
                    ),
                    TextSpan(
                      text: '${S.current.wantNoticeFirstSuffix}\n',
                      style: const TextStyle(
                        color: AppColors.alarmRed,
                      ),
                    ),
                    TextSpan(
                      text: '${S.current.wantNoticeSecond}\n',
                    ),
                    TextSpan(
                      text: '${S.current.wantNoticeThird}\n',
                    ),
                  ],
                ),
              ),
            ],
          ),
        )
      ],
    );
  }

  /*
  生成最低售价、求购最高组件
   */
  Widget getShowPriceItem({required String prefixStr, num? price}) {
    return Expanded(
      child: Column(
        // mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Text(
          //   ' ${price ?? '-'}',
          //   style: const TextStyle(
          //       color: AppColors.primaryYellow,
          //       fontSize: 14.0,
          //       fontWeight: fontWeightMedium),
          // ),
          GetPriceShowWidget(
              price: price, currency: widget.detailItem?.currencyLocal),
          Text(
            prefixStr,
            style: const TextStyle(
              color: AppColors.grayText,
              fontSize: 10.0,
            ),
          ),
        ],
      ),
    );
  }
}

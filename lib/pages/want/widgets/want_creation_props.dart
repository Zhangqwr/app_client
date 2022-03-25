import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/events/want_creation_event.dart';
import 'package:cs2go_app/extensions/num.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/utils/buy_utils.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/extension_context_loading.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:cs2go_app/utils/text_field_util.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/number_controller.dart';
import 'package:cs2go_app/widgets/text_field/price_text_field.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:openapi/openapi.dart';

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

  int _quantity = 1;

  /// 求购，点击支付操作
  void startWantTransaction() async {
    final valid = await RequirementLocalChecker.only(
      context,
      items: [
        RequirementItem.login,
        RequirementItem.account,
      ],
    ).check();
    if (!valid) {
      return;
    }

    int delayMilliseconds = 0;
    if (_priceFocusNode.hasFocus == true) {
      _priceFocusNode.unfocus();
      delayMilliseconds = 250;
    }

    Future.delayed(Duration(milliseconds: delayMilliseconds), () {
      try {
        final total = (double.parse(_priceTextController.text) * _quantity)
            .toStringAsCeilFixed(2);
        openPayView(
            context: context,
            amount: total,
            onPay: (payType) async {
              Navigator.of(context).pop();
              context.showLoading();
              final resp = await getOpenapi().getWantedApi().publishWanted(
                    wantedPublishParams: WantedPublishParams((b) => b
                      ..itemId = widget.detailItem!.id
                      ..quantity = _quantity
                      ..unitPrice = _priceTextController.text),
                  );
              context.hideLoading();
              if (!resp.isSuccess) {
                toastInfo(resp.statusMessage ?? S.current.unknownError);
                return;
              }
              final valid = await RequirementResponseChecker.only(
                context,
                response: resp,
                items: [
                  RequirementItem.account,
                  RequirementItem.steamTradeLink,
                  RequirementItem.accessoryWantBuffer,
                  RequirementItem.inventoryBuffer,
                ],
              ).check();
              if (!valid) {
                return;
              }
              if (resp.data!.code != 0 || resp.data!.data!.status != 1) {
                toastInfo(resp.data!.msg ?? S.current.unknownError);
                return;
              }
              toastInfo(S.current.releaseWantSuc);
              eventBusUtil.emit(WantCreationEvent());
              Navigator.of(context).pop();
            });
      } catch (e) {
        toastInfo(e.toString());
      }
    });
  }

  late String oldRouterName;

  @override
  void initState() {
    super.initState();
    _priceTextController.addListener(() {
      if (_stateSetter != null) {
        _stateSetter!(() {});
      }
    });
    _priceFocusNode.addListener(() {
      if (!_priceFocusNode.hasFocus) {
        CustomTextFieldDefines.verificationEffectivePrice(_priceTextController);
      }
    });
  }

  @override
  void dispose() {
    oldRouterName = '';
    _priceTextController.dispose();
    _priceFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    oldRouterName =
        context.router.stack[context.router.stack.length - 2].routeData.name;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 最低售价 、 求购最高
        Container(
          margin: const EdgeInsets.only(left: 15, right: 15, bottom: 10),
          padding: const EdgeInsets.only(top: 5, bottom: 5),
          decoration: BoxDecoration(
            color: const Color(0xFFF3F4F4),
            borderRadius: BorderRadius.circular(3),
          ),
          child: Flex(
            direction: Axis.horizontal,
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    RichText(
                      text: TextSpan(
                        text: S.current.minSellPrice,
                        style: const TextStyle(
                          color: AppColors.grayText,
                          fontSize: 14.0,
                        ),
                        children: <TextSpan>[
                          TextSpan(
                            text:
                                ' ${widget.detailItem?.minSellPrice?.toMoneyAsSymbol() ?? '-'}',
                            style: const TextStyle(
                              color: AppColors.inputIconColor,
                              fontSize: 16.0,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                width: 1,
                height: 15,
                child: DecoratedBox(
                  decoration: BoxDecoration(color: Color(0xFFE0E2E3)),
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    RichText(
                      text: TextSpan(
                        text: S.current.maxWantPrice,
                        style: const TextStyle(
                          color: AppColors.grayText,
                          fontSize: 14.0,
                        ),
                        children: <TextSpan>[
                          TextSpan(
                            text:
                                ' ${widget.detailItem?.maxWantedPrice?.toMoneyAsSymbol() ?? '-'}',
                            style: const TextStyle(
                              color: AppColors.inputIconColor,
                              fontSize: 16.0,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        // 分割线
        const Divider(height: 17, thickness: 7, color: Color(0xFFF6F8F8)),
        Container(
          margin: const EdgeInsets.only(left: 15, right: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(S.current.wantUnitPrice),
              Container(
                height: 28,
                margin: const EdgeInsets.only(top: 10),
                child: Row(
                  children: [
                    Text(
                      defaultUserModel.currencySymbol,
                      style: const TextStyle(
                        color: AppColors.color000,
                        fontWeight: FontWeight.w600,
                        fontSize: 20,
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 5),
                        child: PriceTextField(
                          focusNode: _priceFocusNode,
                          editingController: _priceTextController,
                          enableCurrency: false,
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
              const Divider(height: 26, thickness: 0.7),
              SizedBox(
                height: 28,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      S.current.wantNum,
                      style: const TextStyle(
                        color: Color(0xFF666666),
                        fontSize: 15,
                      ),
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
              const Divider(height: 26, thickness: 0.7),
              Container(
                margin: const EdgeInsets.only(top: 10),
                child: StatefulBuilder(
                  builder: (BuildContext context, StateSetter stateSetter) {
                    _stateSetter = stateSetter;
                    String showPrice = '';
                    if (_priceTextController.text.isNotEmpty) {
                      showPrice = (double.parse(_quantity.toString()) * double.parse(_priceTextController.text)).toMoneyAsSymbol();
                    }
                    return BtnCustomWidget(
                      minHeight: 42,
                        titleSize: 15,
                        titleColor: AppColors.colorFFF,
                        onPressed: _priceTextController.text.isEmpty
                            ? null
                            : startWantTransaction,
                        title:
                            '${S.current.pay}$showPrice');
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 30, bottom: 10),
                child: Text(
                  '${S.current.wantInstructions}：',
                  style: TextStyle(
                    fontSize: 15,
                    color: AppColors.fromHex('#000000'),
                  ),
                ),
              ),
              RichText(
                text: TextSpan(
                  style: TextStyle(
                    fontSize: 13,
                    height: 2,
                    color: AppColors.fromHex('#000000'),
                  ),
                  children: [
                    TextSpan(
                      text: S.current.wantNoticeFirst,
                    ),
                    TextSpan(
                      text: '${S.current.wantNoticeFirstSuffix}\n',
                      style: const TextStyle(
                        color: AppColors.inputIconColor,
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
}

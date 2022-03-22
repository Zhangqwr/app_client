import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/api/server_error_code.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/extensions/num.dart';
import 'package:cs2go_app/pages/want/want_tabs.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/buy_utils.dart';
import 'package:cs2go_app/utils/extension_context_loading.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/regs.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:cs2go_app/utils/text_field_util.dart';
import 'package:cs2go_app/widgets/number_controller.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:cs2go_app/widgets/yellow_button.dart';
import 'package:dio/dio.dart';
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

  Future<Wanted?> publishWanted(
      int payType, int quantity, int itemId, String unitPrice) async {
    final api = getOpenapi().getWantedApi();
    try {
      Response<PackWanted> resp = await api.publishWanted(
          wantedPublishParams: WantedPublishParams((b) => b
            ..itemId = itemId
            ..quantity = quantity
            ..unitPrice = unitPrice));
      if (resp.statusCode == 200 && resp.data!.code == 0) {
        return resp.data!.data;
      }
      if (resp.data!.code == ServerErrorCode.buyNoMoney) {
        toastInfo('当前账户可用余额不足');
        Navigator.pop(context);
      } else if (resp.data!.code == ServerErrorCode.wantbuyItemExistence) {
        toastInfo('求购物品已存在');
        Navigator.pop(context);
      } else {
        toastInfo(resp.data!.msg.toString());
      }
    } catch (e) {
      Flog(e);
      Navigator.pop(context);
    }
    return null;
  }

  startWantTransaction() async {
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
                toastInfo(resp.statusMessage ?? '未知网络错误');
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
                toastInfo(resp.data!.msg ?? '未知服务器错误');
                return;
              }
              toastInfo('发布求购成功');
              if (oldRouterName == WantTabsPageRoute.name) {
                NavigatorUtils.push(context,
                    WantTabsPageRoute(defaultTab: WantTabsPageTab.launch));
              } else if (oldRouterName == LevelDetailsRoute.name) {
                Navigator.of(context).pop();
              }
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
                        text: '最低售价',
                        style: const TextStyle(
                          color: AppColors.grayText,
                          fontSize: 14.0,
                        ),
                        children: <TextSpan>[
                          TextSpan(
                            text: ' ¥${widget.detailItem!.minSellPrice ?? '-'}',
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
                        text: '求购最高',
                        style: const TextStyle(
                          color: AppColors.grayText,
                          fontSize: 14.0,
                        ),
                        children: <TextSpan>[
                          TextSpan(
                            text:
                                ' ¥${widget.detailItem!.maxWantedPrice ?? '-'}',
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
              const Text('求购单价'),
              Container(
                height: 28,
                margin: const EdgeInsets.only(top: 10),
                child: Row(
                  children: [
                    const Text(
                      '￥',
                      style: TextStyle(
                        color: AppColors.titleFontWeightBold,
                        fontWeight: FontWeight.w600,
                        fontSize: 20,
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 5),
                        child: TextField(
                          controller: _priceTextController,
                          focusNode: _priceFocusNode,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                          ),
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(Regs.price),
                            LengthLimitingTextInputFormatter(10),
                          ],
                          keyboardType:
                              CustomTextFieldDefines.inputTypeDecimals,
                        ),
                      ),
                    )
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
                    const Text(
                      '求购数量',
                      style: TextStyle(
                        color: Color(0xFF666666),
                        fontSize: 15,
                      ),
                    ),
                    Row(
                      children: [
                        NumberControllerWidget(
                          numText: 1,
                          addValueChanged: (int num) {
                            setState(() {
                              _priceFocusNode.unfocus();
                              _quantity = num;
                            });
                          },
                          removeValueChanged: (int num) {
                            setState(() {
                              _priceFocusNode.unfocus();
                              _quantity = num;
                            });
                          },
                          updateValueChanged: (int num) {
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
                    return YellowButtonWidget(
                      text:
                          '支付${_priceTextController.text.isEmpty ? '' : '￥ ${(double.parse(_quantity.toString()) * double.parse(_priceTextController.text)).toStringAsFixed(2)}'}',
                      width: double.infinity,
                      onPressed: _priceTextController.text.isEmpty
                          ? null
                          : startWantTransaction,
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 30, bottom: 10),
                child: Text(
                  '求购需知：',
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
                  children: const [
                    TextSpan(
                      text: '1.卖家发起供应报价后，您（求购方）需要在12小时内接受报价，',
                    ),
                    TextSpan(
                      text: '否则扣除2%求购金额给卖家作为补偿。\n',
                      style: TextStyle(
                        color: AppColors.inputIconColor,
                      ),
                    ),
                    TextSpan(
                      text: '2.请不要修改和取消报价，将导致永久封禁求购功能。\n',
                    ),
                    TextSpan(
                      text: '3.请合理使用求购功能，避免频繁发起和取消求购。\n',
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

//需要配合以下限制
// WhitelistingTextInputFormatter(RegExp("[0-9.]")),
// LengthLimitingTextInputFormatter(6),
class MoneyTextInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    String newvalueText = newValue.text;
    if (newvalueText == ".") {
      //第一个数为.
      newvalueText = "0.";
    } else if (newvalueText.contains(".")) {
      if (newvalueText.lastIndexOf(".") != newvalueText.indexOf(".")) {
        //输入了2个小数点
        newvalueText = newvalueText.substring(0, newvalueText.lastIndexOf('.'));
      } else if (newvalueText.length - 1 - newvalueText.indexOf(".") > 2) {
        //输入了1个小数点 小数点后两位
        newvalueText = newvalueText.substring(0, newvalueText.indexOf(".") + 3);
      }
    } else if (int.parse(newvalueText) >= 990000) {
      newvalueText = "990000";
    } else if (int.parse(newvalueText) < 0.02) {
      newvalueText = "0.02";
    }

    return TextEditingValue(
      text: newvalueText,
      selection: TextSelection.collapsed(offset: newvalueText.length),
    );
  }
}

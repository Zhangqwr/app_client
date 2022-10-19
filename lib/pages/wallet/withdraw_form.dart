import 'dart:async';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/business_type.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/build_context.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/models/config_store.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/provider/current_locale.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/tool/event_tracker_wallet.dart';
import 'package:cs2go_app/utils/utils.dart';
import 'package:cs2go_app/widgets/button/button.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/state_future_builder.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:decimal/decimal.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:openapi/openapi.dart';

typedef WithdrawFormValueChanged = Function(double amount, UserModel user);

/// 提现表单
class WithdrawForm extends StatefulWidget {
  const WithdrawForm({Key? key, required this.onChanged, required this.user})
      : super(key: key);

  final WithdrawFormValueChanged onChanged;
  final UserModel user;

  @override
  State<WithdrawForm> createState() => _WithdrawFormState();
}

class _WithdrawFormState extends State<WithdrawForm> {
  final TextEditingController _amountController = TextEditingController();

  // Bank? currentBank;
  late Future<List<Bank>> _futureBankList;
  Decimal serviceFeeRate = Decimal.parse("0.01");
  Decimal withdrawMinFee = Decimal.parse("2");
  UserModel userModel = UserModel();

  bool validateForm() {
    bool rs = false;
    try {
      /// 验证提现金额和收款账号
      rs = _amountController.text.isNotEmpty &&
          Decimal.parse(_amountController.text).compareTo(Decimal.zero) > 0 &&
          userModel.user!.bankCardNumber != null &&
          Decimal.parse(_amountController.text).compareTo(Decimal.parse(
                  ConfigStore.instance.withdrawMinAmountString)) >=
              0 &&
          Decimal.parse(_amountController.text).compareTo(Decimal.parse(
                  ConfigStore.instance.withdrawMaxAmountString)) <=
              0 &&
          Decimal.parse(userModel.cashBalance)
                  .compareTo(Decimal.parse(_amountController.text)) >=
              0;
    } catch (e) {
      return false;
    }
    return rs;
  }

  @override
  void initState() {
    super.initState();
    _futureBankList = _getBankList();
    _amountController.addListener(() {
      setState(() {});
    });
    setState(() {
      serviceFeeRate = Decimal.parse(ConfigStore.instance.withdrawRateString);
      withdrawMinFee =
          Decimal.parse(ConfigStore.instance.withdrawRateMinFeeString);
      userModel = defaultUserModel;
    });
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  Future<List<Bank>> _getBankList() async {
    try {
      final api = BaseNetWork.instance.openapi.getAccountApi();
      Response<PackListAbcBank> resp = await api.bankList(status: 2);
      if (resp.statusCode == 200 && resp.data != null) {
        final result = resp.data!.data!.toList();
        return result;
      } else {
        toastInfo(S.current.networkError);
      }
      throw resp.data!.msg!;
    } catch (e) {
      rethrow;
    }
  }

  /// 创建收款账号展示样式
  Widget buildBankCard(BuildContext context, List<Bank> bankList) {
    Bank? currentBank;
    if (userModel.user!.bankCardNumber != null &&
        (userModel.user?.bankId ?? 0) > 0) {
      for (var element in bankList) {
        if (element.id == userModel.user!.bankId) {
          currentBank = element;
        }
      }
      String bankName = "";
      switch (currentLocale.value?.languageCode) {
        case "en":
          bankName = currentBank!.nameEn!;
          break;
        case "zh":
          bankName = currentBank!.nameZh!;
          break;
        case "th":
          bankName = currentBank!.nameThai!;
          break;
        default:
          bankName = currentBank!.nameThai!;
          break;
      }
      // 格式化显示的银行卡号
      String showBankCardNumber = "****";
      final bankCardNumber = userModel.user?.bankCardNumber;
      if (bankCardNumber != null && bankCardNumber.length >= 4) {
        showBankCardNumber = showBankCardNumber +
            bankCardNumber.substring(bankCardNumber.length - 4);
      }
      // 展示账号
      return CustomGestureDetector(
        onTap: () {
          NavigatorUtils.push(
                  context, AddBankCardPageRoute(type: 2, bankList: bankList))
              .then((value) {
            userModel.refreshUserInfo();
            setState(() {
              userModel = defaultUserModel;
            });
          });
        },
        child: Row(
          children: [
            SizedBox(
                height: 30, width: 30, child: NetImage(url: currentBank.icon)),
            Gaps.hGap4,
            Expanded(
                child: Text("$bankName($showBankCardNumber)",
                    style: TextStyle(
                      fontSize: 28.customFit,
                      color: AppColors.color333,
                    ))),
            SizedBox(
                height: 12,
                width: 12,
                child: IconFont(
                  IconNames.icon_details,
                  color: '#424242',
                  size: 12,
                )),
          ],
        ),
      );
    } else {
      // 添加账号
      return Row(children: [
        Expanded(
          child: SelectableText(
            S.current.pleaseAdd + S.current.withdrawIncomeAccount,
            style: const TextStyle(
              color: AppColors.textGrey,
              fontSize: 15,
            ),
            onTap: () {
              NavigatorUtils.push(context,
                      AddBankCardPageRoute(type: 1, bankList: bankList))
                  .then((value) {
                userModel.refreshUserInfo();
                setState(() {
                  userModel = defaultUserModel;
                });
              });
            },
          ),
        ),
        IconFont(
          IconNames.icon_details,
          color: '#424242',
          size: 12,
        ),
      ]);
    }
  }

  String estimatedWithdrawAmount(String? moneyStr, String feeStr) {
    if (moneyStr == null || moneyStr.isEmpty) {
      return "0.00";
    }
    try {
      Decimal money = Decimal.parse(moneyStr);
      Decimal fee = Decimal.parse(feeStr);
      if ((money - fee).compareTo(Decimal.parse("0.00")) < 0) {
        return "0.00";
      }
      return (money - fee).toString();
    } catch (e) {
      return "0.00";
    }
  }

  String calServiceFee(String? moneyStr, Decimal rate) {
    if (moneyStr == null || moneyStr.isEmpty) {
      return "0";
    }
    try {
      Decimal money = Decimal.parse(moneyStr);
      Decimal fee = money * rate;
      if (fee < withdrawMinFee) {
        fee = withdrawMinFee;
      }

      /// 精度处理：保留0位小数，第1位小数之后大于0则第个位小数+1
      int dotIndex = fee.toString().lastIndexOf(".");
      if (dotIndex >= 0) {
        String fee1 = fee.toString().substring(0, dotIndex);
        if ((Decimal.parse(fee.toString()) - Decimal.parse(fee1))
                .compareTo(Decimal.zero) >
            0) {
          fee = Decimal.parse(fee1) + Decimal.parse("1");
        }
      }

      String feeStr = fee.toStringAsFixed(0);
      return feeStr;
    } catch (e) {
      return "0";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 银行卡按钮
        Container(
            margin: const EdgeInsets.only(top: 0),
            child: Row(children: [
              AppButton.positive(
                // height: 42,
                padding: EdgeInsets.symmetric(vertical: 6, horizontal: 13),
                alignment: Alignment.center,
                text: S.current.bankCard,
                onPressed: () async {},
              ),
            ])),
        // 提现金额
        WithdrawFormItem(
            left: WithdrawFormItemTitle(
              S.current.withdrawAmount,
            ),
            right: Row(children: [
              Expanded(
                child: TextField(
                  controller: _amountController,
                  inputFormatters: [LengthLimitingTextInputFormatter(5)],
                  keyboardType: const TextInputType.numberWithOptions(
                    signed: false,
                    decimal: false,
                  ),
                  style: const TextStyle(
                    color: AppColors.primaryYellow,
                    fontSize: 15,
                  ),
                  decoration: InputDecoration(
                    hintText: S.current.maxWithdraw +
                        userModel.cashBalance.toString().insertSymbolAtStart(),
                    hintMaxLines: 1,
                    border: InputBorder.none,
                  ),
                ),
              ),
              SelectableText(
                S.current.all,
                style: TextStyle(
                    color: AppColors.primaryYellow, fontSize: 28.customFit),
                onTap: () {
                  if (Decimal.parse(userModel.cashBalance).compareTo(
                              Decimal.parse(ConfigStore
                                  .instance.withdrawMinAmountString)) >=
                          0 &&
                      Decimal.parse(userModel.cashBalance).compareTo(
                              Decimal.parse(ConfigStore
                                  .instance.withdrawMaxAmountString)) <=
                          0) {
                    _amountController.text =
                        userModel.cashBalance.split(".")[0];
                  } else {
                    toastInfo(S.current.cashBalanceOutRange);
                  }
                },
              ),
            ])),
        // 预计到账
        WithdrawFormItem(
          left: WithdrawFormItemTitle(
            S.current.estimatedWithdraw,
          ),
          right: Row(children: [
            Text(
              estimatedWithdrawAmount(_amountController.text,
                      calServiceFee(_amountController.text, serviceFeeRate))
                  .toString()
                  .insertSymbolAtStart(),
              style: const TextStyle(color: AppColors.primaryYellow),
            ),
            Text(
              "(" +
                  S.current.serviceCharge +
                  calServiceFee(_amountController.text, serviceFeeRate)
                      .insertSymbolAtStart() +
                  ")",
              style:
                  TextStyle(color: AppColors.color666, fontSize: 22.customFit),
            ),
          ]),
        ),
        // 收款账号
        WithdrawFormItem(
          left: WithdrawFormItemTitle(
            S.current.withdrawIncomeAccount,
          ),
          right: StateFutureBuilder<List<Bank>>(
            future: _futureBankList,
            builder: (BuildContext context, List<Bank> data) {
              return buildBankCard(context, data);
            },
            errorWidgetBuilder: (BuildContext context, Object error) {
              return SelectableText(
                "${error.asErrorString()},${S.current.pleaseRetry}",
                onTap: () {
                  setState(() {
                    _futureBankList = _getBankList();
                  });
                },
              );
            },
          ),
        ),
        // 提现按钮
        AppButton.positive(
          height: 42,
          enabled: validateForm(),
          alignment: Alignment.center,
          text: S.of(context).confirmToWithdraw,
          onPressed: () async {
            EventTrackerWallet.walletWithdrawConfirm();
            await context.hideKeyboard();
            if (!validateForm()) {
              return;
            }
            context.showLoading();
            try {
              final api = BaseNetWork.instance.openapi.getAccountApi();
              Response<PackBool> resp =
                  await api.withdraw(amount: _amountController.text);
              context.hideLoading();

              /// 弹窗提示
              final checker = RequirementChecker.only(items: [
                RequirementItem.account,
                RequirementItem.withdrawCountBuffer,
                RequirementItem.cashBalance,
              ]);
              final processor = await checker.check(response: resp);
              if (processor != null) {
                processor.process(context, BusinessTypeEnum.withdrawal);
                return;
              }
              if (resp.statusCode == 200 &&
                  resp.data != null &&
                  resp.data!.data!) {
                toastInfo(S.current.submittedAndWillTransferredAfterDays(5));
              }

              await userModel.refreshUserInfo();
              widget.onChanged(double.parse(_amountController.text), userModel);
              _amountController.clear();
            } catch (e) {
              context.hideLoading();
              toastInfo(e.asErrorString());
            }
          },
        ),
      ],
    );
  }
}

/// 表单条目
class WithdrawFormItem extends StatelessWidget {
  const WithdrawFormItem({
    Key? key,
    required this.left,
    required this.right,
    this.enableDivider = true,
  }) : super(key: key);

  final Widget left;
  final Widget right;
  final bool enableDivider;

  @override
  Widget build(BuildContext context) {
    final child = SizedBox(
      height: 60,
      child: Row(
        children: [
          Flexible(
            child: left,
            flex: 1,
            fit: FlexFit.tight,
          ),
          Flexible(
            child: right,
            flex: 3,
            fit: FlexFit.tight,
          ),
        ],
      ),
    );
    if (enableDivider) {
      return Column(
        children: [
          child,
          const Divider(
            height: 1,
          )
        ],
      );
    }
    return child;
  }
}

class WithdrawFormItemTitle extends StatelessWidget {
  const WithdrawFormItemTitle(
    this.title, {
    Key? key,
  }) : super(key: key);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 14,
        color: AppColors.color333,
      ),
    );
  }
}

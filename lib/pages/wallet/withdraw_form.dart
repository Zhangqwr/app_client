import 'dart:async';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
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
import 'package:cs2go_app/utils/extension_context_loading.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/widgets/button/button.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/state_future_builder.dart';
import 'package:cs2go_app/widgets/text_field/price_text_field.dart';
import 'package:cs2go_app/widgets/toast.dart';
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
  double serviceFeeRate = 0.01;
  double withdrawMinFee = 2;
  UserModel userModel = UserModel();

  @override
  void initState() {
    super.initState();
    _futureBankList = _getBankList();
    _amountController.addListener(() {
      setState(() {});
    });
    setState((){
      serviceFeeRate = ConfigStore.instance.withdrawRate;
      withdrawMinFee = ConfigStore.instance.withdrawRateMinFee;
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

  Widget buildBankCard(
      BuildContext context, List<Bank> bankList) {
    Bank? currentBank;
    if (userModel.user!.bankCardNumber != null) {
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
      return ListTile(
        trailing: SizedBox(
            height: 12,
            width: 12,
            child: IconFont(
              IconNames.icon_details,
              color: '#424242',
              size: 12,
            )),
        title: Text("$bankName(${userModel.user!.bankCardNumber!.substring(6)})",
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black,
            )),
        leading: SizedBox(
            height: 30, width: 30, child: NetImage(url: currentBank.icon)),
        onTap: () {
          NavigatorUtils.push(
              context, AddBankCardPageRoute(type: 2, bankList: bankList)).then((value) {
            userModel.refreshUserInfo();
            setState((){
              userModel = defaultUserModel;
            });
          });
        },
      );
    } else {
      return Row(children: [
        Flexible(
          flex: 5,
          fit: FlexFit.tight,
          child: SelectableText(
            S.current.pleaseAdd + S.current.withdrawIncomeAccount,
            style: const TextStyle(
              color: AppColors.textGrey,
              fontSize: 15,
            ),
            onTap: () {
              NavigatorUtils.push(
                  context, AddBankCardPageRoute(type: 1, bankList: bankList)).then((value) {
                userModel.refreshUserInfo();
                setState((){
                  userModel = defaultUserModel;
                });
              });
            },
          ),
        ),
        Flexible(
          flex: 1,
          fit: FlexFit.tight,
          child: IconFont(
            IconNames.icon_details,
            color: '#424242',
            size: 12,
          ),
        ),
      ]);
    }
  }

  double calServiceFee(String? moneyStr, double rate){
    if(moneyStr==null||moneyStr.isEmpty){
      return 0.00;
    }
    double money = double.parse(moneyStr);
    double fee = money * rate;
    if(fee<withdrawMinFee){
      fee = withdrawMinFee;
    }
    return fee;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        WithdrawFormItem(
            left: WithdrawFormItemTitle(
              S.current.withdrawAmount,
            ),
            right: Row(children: [
              Flexible(
                  flex: 6,
                  fit: FlexFit.tight,
                  child: PriceTextField(
                      min: ConfigStore.instance.withdrawMinAmount
                          .toStringAsFixed(0),
                      max: ConfigStore.instance.withdrawMaxAmount
                          .toStringAsFixed(0),
                      editingController: _amountController,
                      builder: (
                        BuildContext context,
                        TextEditingController? editingController,
                        TextInputType keyboardType,
                        List<TextInputFormatter> inputFormatters,
                        FocusNode focusNode,
                      ) {
                        return TextField(
                          controller: editingController,
                          inputFormatters: inputFormatters,
                          focusNode: focusNode,
                          keyboardType: const TextInputType.numberWithOptions(
                              signed: false, decimal: false),
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 15,
                          ),
                          decoration: InputDecoration(
                            hintText: S.current.maxWithdraw +
                                userModel.cashBalance
                                    .toString()
                                    .insertSymbolAtStart(),
                            hintMaxLines: 1,
                            border: InputBorder.none,
                          ),
                        );
                      })),
              Flexible(
                flex: 2,
                fit: FlexFit.tight,
                child: SelectableText(
                  S.current.all,
                  style: const TextStyle(color: AppColors.primaryYellow),
                  onTap: () {
                    _amountController.text = userModel.cashBalance;
                  },
                ),
              ),
            ])),
        // Container(
        //     margin: const EdgeInsets.only(top: 20),
        //     child: Row(children: [
        //       AppButton.positive(
        //         height: 42,
        //         alignment: Alignment.center,
        //         text: S.current.bankCard,
        //         onPressed: () async {},
        //       ),
        //       Container(
        //         margin: const EdgeInsets.only(left: 20),
        //         child: AppButton.negative(
        //           height: 42,
        //           alignment: Alignment.center,
        //           text: S.current.pleaseWaitForComming,
        //           onPressed: () async {},
        //         ),
        //       ),
        //     ])),
        Container(
            margin: const EdgeInsets.only(top: 0, bottom: 0),
            child: WithdrawFormItem(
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
            )),
        Container(
            margin: const EdgeInsets.only(top: 0, bottom: 0),
            child: WithdrawFormItem(
              left: WithdrawFormItemTitle(
                S.current.serviceFee,
              ),
              right: Text(calServiceFee(_amountController.text,serviceFeeRate).toString().insertSymbolAtStart(),
                style: const TextStyle(color: AppColors.primaryYellow),
              ),
            )),
        AppButton.positive(
          height: 42,
          alignment: Alignment.center,
          text: S.of(context).commonBtnTitleConfirm,
          onPressed: () async {
            await context.hideKeyboard();
            context.showLoading();
            try {
              final api = BaseNetWork.instance.openapi.getAccountApi();

              Response<PackBool> resp = await api.withdraw(
                  amount: (double.parse(_amountController.text) * 100).toInt());

              /// 弹窗提示

              final checker = RequirementChecker.only(items: [
                RequirementItem.account,
                RequirementItem.cashBalance,
              ]);
              final processor = await checker.check(response: resp);
              if (processor != null) {
                processor.process(context).then((data) async {
                  context.hideLoading();
                });
                return;
              }
              if (resp.statusCode == 200 &&
                  resp.data != null &&
                  resp.data!.data!) {
                toastInfo(S.current.submittedAndWillTransferredAfterDays(5));
              }

              /// 延迟3秒确保更新余额
              // Timer(const Duration(milliseconds: 3000), () async {
              await userModel.refreshUserInfo();
              widget.onChanged(
                  double.parse(_amountController.text), userModel);
              _amountController.clear();
              context.hideLoading();
              // });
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

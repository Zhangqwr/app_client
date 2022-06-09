import 'dart:async';

import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/wallet/withdraw_form.dart';
import 'package:cs2go_app/provider/current_locale.dart';
import 'package:cs2go_app/utils/extension_context_loading.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/text_field_util.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/my_wrap.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

import '../../api/api.dart';

/// 添加银行卡页面
class AddBankCardPage extends StatefulWidget {
  const AddBankCardPage(
      @QueryParam("type") this.type, @QueryParam("bankList") this.bankList,
      {Key? key})
      : super(key: key);

  /// 1:添加 2:修改
  final int? type;
  final List<Bank>? bankList;

  @override
  _AddBankCardPageState createState() => _AddBankCardPageState();
}

class _AddBankCardPageState extends State<AddBankCardPage> {
  final TextEditingController _cardNumberController = TextEditingController();

  Future<List<Bank>> getBankList() async {
    final api = BaseNetWork.instance.openapi.getAccountApi();
    try {
      Response<PackListAbcBank> resp = await api.bankList(status: 2);

      if (resp.statusCode == 200 && resp.data != null) {
        setState(() {
          bankList = resp.data!.data!.toList();
          bankLoaded = true;
        });
        return resp.data!.data!.toList();
      } else {
        setState(() {
          bankLoaded = true;
        });
      }
    } catch (e) {
      Log.d(e);
    }
    return [];
  }

  List<Bank> bankList = [];
  int selectedValue = 0;
  int selectedId = 0;
  String selectedText = "";
  bool bankLoaded = false;

  bool validateForm() {
    bool rs = false;

    /// 校验银行卡号位数为10位
    rs = _cardNumberController.text.length == 10;
    return rs;
  }

  Widget _buildGenderPicker() {
    return CupertinoPicker(
      itemExtent: 40,
      magnification: 1.2,
      onSelectedItemChanged: (value) {
        setState(() {
          selectedValue = value;
        });
      },
      children: bankList.map((data) {
        String text = "";
        switch (currentLocale.value?.languageCode) {
          case "en":
            text = data.nameEn!;
            break;
          case "zh":
            text = data.nameZh!;
            break;
          case "th":
            text = data.nameThai!;
            break;
          default:
            text = data.nameThai!;
            break;
        }
        return Container(
            margin: const EdgeInsets.only(top: 5), child: Text(text));
      }).toList(),
    );
  }

  //点击选择
  Future<void> _didClickSelectedOption() async {
    if (bankList.isEmpty) {
      toastInfo(S.current.placeholderNoDataMsg);
    } else {
      showCupertinoModalPopup(
          context: context,
          builder: (BuildContext buildContext) {
            return Container(
              color: Colors.white,
              height: 250,
              child: Column(
                children: <Widget>[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      TextButton(
                        onPressed: () {
                          Navigator.pop(buildContext);
                        },
                        child: Text(S.current.commonBtnTitleCancel,
                            style: const TextStyle(color: Colors.black)),
                      ),
                      TextButton(
                        onPressed: () {
                          String text = "";
                          switch (currentLocale.value?.languageCode) {
                            case "en":
                              text = bankList[selectedValue].nameEn!;
                              break;
                            case "zh":
                              text = bankList[selectedValue].nameZh!;
                              break;
                            case "th":
                              text = bankList[selectedValue].nameThai!;
                              break;
                            default:
                              text = bankList[selectedValue].nameThai!;
                              break;
                          }
                          setState(() {
                            selectedId = bankList[selectedValue].id;
                            selectedText = text;
                          });

                          Navigator.pop(buildContext);
                        },
                        child: Text(S.current.commonBtnTitleSure,
                            style: const TextStyle(color: Colors.black)),
                      ),
                    ],
                  ),
                  Expanded(
                    child: DefaultTextStyle(
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 22,
                      ),
                      child: _buildGenderPicker(),
                    ),
                  ),
                ],
              ),
            );
          });
    }
  }

  @override
  initState() {
    super.initState();
    if (widget.bankList!.isNotEmpty) {
      setState(() {
        bankLoaded = true;
        bankList = widget.bankList!;
      });
    }
    if (widget.type == 2) {
      final user = context.read<UserModel>();

      /// 填入银行卡号
      _cardNumberController.text = user.user!.bankCardNumber ?? "";

      /// 预设银行机构
      if (bankList.isNotEmpty) {
        setState(() {
          selectedId = user.user!.bankId ?? 0;
        });

        String text = "";
        int index = 0;
        for (var data in bankList) {
          if (data.id == selectedId) {
            switch (currentLocale.value?.languageCode) {
              case "en":
                text = data.nameEn!;
                break;
              case "zh":
                text = data.nameZh!;
                break;
              case "th":
                text = data.nameThai!;
                break;
              default:
                text = data.nameThai!;
                break;
            }
            setState(() {
              selectedText = text;
              selectedValue = index;
            });
            index++;
          }
        }
      }
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext buildContext) {
    List<Widget> formWidgets = <Widget>[];
    formWidgets.add(WithdrawFormItem(
        left: WithdrawFormItemTitle(
          S.current.bankAgent,
        ),
        right: Row(children: [
          Flexible(
              flex: 6,
              fit: FlexFit.tight,
              child: SelectableText(
                (selectedText != "")
                    ? selectedText
                    : S.current.pleaseSelectBankAgent,
                style: TextStyle(
                  color: (selectedText != "") ? Colors.black : Colors.grey,
                  fontSize: 15,
                ),
                onTap: () async {
                  if (!bankLoaded) {
                    context.showLoading();
                    await getBankList();
                    context.hideLoading();
                    _didClickSelectedOption();
                  } else {
                    _didClickSelectedOption();
                  }
                },
              )),
          Flexible(
            child: IconFont(
              IconNames.icon_details,
              color: '#424242',
              size: 12,
            ),
            flex: 1,
            fit: FlexFit.tight,
          ),
        ])));
    List<TextInputFormatter>? bankCardNumberFormatters =
        CustomTextFieldDefines.inputFormatterInteger;
    bankCardNumberFormatters!.add(LengthLimitingTextInputFormatter(10));
    formWidgets.add(WithdrawFormItem(
        left: WithdrawFormItemTitle(
          S.current.bankCardNumber,
        ),
        right: Row(children: [
          Flexible(
              flex: 6,
              fit: FlexFit.tight,
              child: TextField(
                controller: _cardNumberController,

                /// TODO：具体银行与银行卡号规则的限制
                inputFormatters: bankCardNumberFormatters,
                // focusNode: focusNode,
                keyboardType: const TextInputType.numberWithOptions(
                    signed: false, decimal: true),
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 15,
                ),
                decoration: InputDecoration(
                  hintText: S.current.pleaseInputBankCardNumberWithLength(10),
                  hintMaxLines: 1,
                  border: InputBorder.none,
                ),
              )),
        ])));

    return MyWrap.myScaffold(
      "",
      context,
      SafeArea(
        child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(children: [
              Expanded(
                  child: Column(children: [
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(top: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                          (widget.type == 1
                                  ? S.current.add
                                  : S.current.modify) +
                              S.current.bankCard,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              color: Colors.black, fontSize: 25)),
                    ],
                  ),
                ),
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(top: 10),
                  child: Text(S.current.pleaseBindOwnerBankCard,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          color: AppColors.color333, fontSize: 15)),
                ),
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(top: 20),
                ),
                Expanded(
                    child: ListView(
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  children: formWidgets,
                )),
                Container(
                    margin: const EdgeInsets.only(bottom: 20),
                    child: BtnCustomWidget(
                      title: S.current.commonBtnTitleConfirm,
                      titleSize: 15,
                      titleColor: AppColors.colorFFF,
                      height: 42,
                      onPressed: () async {
                        /// 校验输入
                        if (!validateForm()) {
                          toastInfo(S.current
                              .pleaseInputBankCardNumberWithLength(10));
                          return;
                        }
                        final api =
                            BaseNetWork.instance.openapi.getAccountApi();
                        context.showLoading();
                        try {
                          Response<PackBool> resp = await api.bindBankCard(
                              bankId: selectedId,
                              bankCardNumber: _cardNumberController.text);
                          context.hideLoading();
                          if (resp.statusCode == 200 &&
                              resp.data != null &&
                              resp.data!.data!) {
                            toastInfo(S.current.add + S.current.success);
                            final user = context.read<UserModel>();
                            await user.refreshUserInfo();

                            Navigator.pop(context);
                          } else {
                            toastInfo(S.current.add + S.current.fail);
                          }
                        } catch (e) {
                          Log.d(e);
                        }
                      },
                    )),
              ])),
            ])),
      ),
    );
  }
}

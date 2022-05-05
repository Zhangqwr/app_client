import 'dart:async';
import 'dart:convert';

import 'package:built_collection/src/list.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/order/order_status_enum.dart';
import 'package:cs2go_app/pages/wallet/withdraw_form.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/int_format.dart';
import 'package:cs2go_app/widgets/my_wrap.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/widgets/counter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../api/api.dart';

/// 添加银行卡页面
class AddBankCardPage extends StatefulWidget {
  const AddBankCardPage(
      {Key? key})
      : super(key: key);

  @override
  _AddBankCardPageState createState() => _AddBankCardPageState();
}

class _AddBankCardPageState extends State<AddBankCardPage> {
  String amount = "-";
  final TextEditingController _cardNumberController = TextEditingController();


  Future<List<Bank>> getBankList() async {
    final api = BaseNetWork.instance.openapi.getAccountApi();
    try {
      Response<PackListAbcBank> resp = await api.bankList(status:2);
      if (resp.statusCode == 200 && resp.data != null ) {
        setState(() {
          bankList = resp.data!.data!.toList();
        });
        return resp.data!.data!.toList();
      }
    } catch (e) {
      Log.d(e);
    }
    return [];
  }

  List<String> pickerOptions = [
    "SCB",
    "KBANK",
  ];
  List<Bank> bankList = [];
  int selectedValue = 0;
  int selectedId = 0;
  String selectedText = "SCB";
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
        return Container(
          margin: const EdgeInsets.only(top:5),
            child:Text(data.nameThai!)
        );
      }).toList(),
    );
  }

  //点击选择
  Future<void> _didClickSelectedOption() async {

    if(bankList.isEmpty){
      toastInfo(S.current.placeholderNoDataMsg);
    }else{
      selectedValue = 0;
      selectedId = bankList[0].id;
      showCupertinoModalPopup(
          context: context,
          builder: (BuildContext context) {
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
                          Navigator.pop(context);
                        },
                        child: Text(S.current.commonBtnTitleCancel,style: const TextStyle(color:Colors.black)),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                          setState(() {
                            selectedText = bankList[selectedValue].nameThai!;
                            selectedId = bankList[selectedValue].id;
                          });
                        },
                        child: Text(S.current.commonBtnTitleSure,style: const TextStyle(color:Colors.black)),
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
    getBankList();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> formWidgets = <Widget>[];
    formWidgets.add(
        WithdrawFormItem(
            left: WithdrawFormItemTitle(
              '银行机构',
            ),
            right: Row(
                children:[
                  Flexible(
                      flex: 6,
                      fit: FlexFit.tight,
                      child:SelectableText(
                        (selectedText!=null&&selectedText!="")?selectedText:"请选择银行机构",
                        style: TextStyle(
                          color: (selectedText!=null&&selectedText!="")?Colors.black:Colors.grey,
                          fontSize: 15,
                        ),
                        onTap: (){
                          _didClickSelectedOption();
                        },
                      )


                  ),
                  Flexible(
                    child: IconFont(
                      IconNames.icon_details,
                      color: '#424242',
                      size: 12,
                    ),
                    flex: 1,
                    fit: FlexFit.tight,
                  ),
                ]
            )
        )
    );
    formWidgets.add(
      WithdrawFormItem(
          left: WithdrawFormItemTitle(
            '银行卡号',
          ),
          right: Row(
              children:[
                Flexible(
                    flex: 6,
                    fit: FlexFit.tight,
                    child:TextField(
                      controller: _cardNumberController,
                      // inputFormatters: inputFormatters,
                      // focusNode: focusNode,
                      keyboardType: const TextInputType.numberWithOptions(
                          signed: false, decimal: false),
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 15,
                      ),
                      decoration: InputDecoration(
                        hintText: "请输入10位银行卡号",
                        hintMaxLines: 1,
                        border: InputBorder.none,
                      ),
                    )


                ),
              ]
          )
      )
    );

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
                      Text("添加银行卡",
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.black, fontSize: 25)),
                    ],
                  ),
                ),
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(top: 10),
                  child: Text(
                      "请绑定持卡人本人的银行卡",
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: AppColors.color333, fontSize: 15)),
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
                    )
                ),
              ])),
            ])),
      ),
    );
  }
}

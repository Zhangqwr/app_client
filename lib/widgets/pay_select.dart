import 'dart:math';

import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/widgets/yellowButton.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:decimal/decimal.dart';

class PaySelection extends StatefulWidget {
  PaySelection({required String amount, Key? key, required this.OnPay})
      : super(key: key) {
    this.amount = Decimal.parse(amount);
  }
  final void Function(String payType) OnPay;

  late Decimal amount;
  @override
  _PaySelection createState() => _PaySelection();
}

class _PaySelection extends State<PaySelection> {
  String? _groupValue = "";

  bool get isSelected => _groupValue != null && _groupValue!.length > 0;

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<UserModel>(context);
    var txt = "包含不可提现余额￥" + model.nonCashBalance + "可提现余额￥" + model.balance;
    var txt2 = "余额支付" + "（￥ " + this.widget.amount.toString() + "）";
    return Container(
      child: Column(
        children: [
          RadioListTile(
              secondary: IconFont(IconNames.icon_balance),
              value: "balance",
              selected: false,
              activeColor: Colors.red,
              groupValue: _groupValue,
              controlAffinity: ListTileControlAffinity.trailing,
              title: Text(txt2),
              subtitle: Text(txt),
              onChanged: (String? value) {
                setState(() {
                  _groupValue = value;
                });
              }),
          Divider(height: 1, color: Colors.grey),
          RadioListTile(
              value: "alipay",
              title: Text("支付宝支付"),
              activeColor: Colors.red,
              secondary: IconFont(IconNames.icon_alipay),
              controlAffinity: ListTileControlAffinity.trailing,
              groupValue: _groupValue,
              onChanged: (String? value) {
                setState(() {
                  _groupValue = value;
                });
              }),
          Divider(height: 1, color: Colors.grey),
          RadioListTile(
              value: "wechat",
              title: Text("微信支付"),
              secondary: IconFont(IconNames.icon_we_chat),
              controlAffinity: ListTileControlAffinity.trailing,
              activeColor: Colors.red,
              groupValue: _groupValue,
              onChanged: (String? value) {
                setState(() {
                  _groupValue = value;
                });
              }),
          Container(
            height: 20,
            color: Colors.transparent,
          ),
          Container(
            height: 60,
            padding: const EdgeInsets.all(10),
            child: YellowButtonWidget(
              text: '支付',
              width: double.infinity,
              onPressed: isSelected
                  ? () {
                      this.widget.OnPay(_groupValue!);
                    }
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}

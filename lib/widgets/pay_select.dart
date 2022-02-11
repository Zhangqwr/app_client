import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:flutter/material.dart';

class PaySelection extends StatefulWidget {
  PaySelection({Key? key}) : super(key: key);
  @override
  _PaySelection createState() => _PaySelection();
}


class _PaySelection extends State<PaySelection> {
  String? _groupValue = "语文";

  @override
  Widget build(BuildContext context) {
  return Container(
    child: Column(
      children: [
        // Container(
        //     height: 200,
        //     color: Colors.transparent,
        //     child: GestureDetector(
        //       onTap: () {
        //         Navigator.pop(context);
        //       },
        //     )),
        RadioListTile(
            secondary: IconFont(IconNames.icon_balance),
            value: "balance",
            selected: true,
            activeColor: Colors.red,
            groupValue: _groupValue,
            controlAffinity: ListTileControlAffinity.trailing,
            title: Text("余额支付"),
            subtitle: Text("剩余xx"),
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
            height: 50,
            color: Colors.transparent,
        ),
        Container(
          height: 50,
          color: Colors.grey
        ),
      ],
    ),
  );
}
}
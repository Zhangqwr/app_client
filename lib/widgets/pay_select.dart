import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/yellowButton.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// 默认的付款弹出框高度
const double defaultPaySelectionHeight = 450;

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

  bool get isSelected => _groupValue != null && _groupValue!.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<UserModel>(context);
    var txt = "包含不可提现余额￥" + model.balance + "可提现余额￥" + model.cashBalance;
    var txt2 = "余额支付" "（￥ " + widget.amount.toString() + "）";

    return Container(
      padding: EdgeInsets.only(bottom: duPaddingBottom(context)),
      child: Column(
        children: [
          Container(
            height: 40,
            width: double.infinity,
            margin: const EdgeInsets.only(
              left: 10,
              right: 5,
            ),
            child: Stack(
              children: [
                const Center(
                  child: Text(
                    "付款",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF36393D),
                      fontSize: 14,
                    ),
                  ),
                ),
                Positioned(
                    top: 0,
                    right: 0,
                    bottom: 0,
                    child: IconButton(
                      alignment: Alignment.centerRight,
                      icon: IconFont(
                        IconNames.icon_close,
                        size: 12,
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ))
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            margin: const EdgeInsets.only(bottom: 12),
            width: double.infinity,
            color: AppColors.fromHex('#14191E'),
            child: Center(
              child: Text(
                '您支付成功后，5分钟请发送Steam报价，卖家将在12小时内发货',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.fromHex('#FFFFFF'),
                ),
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.only(bottom: 20),
            child: Center(
              child: Text(
                '¥${widget.amount}',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 30,
                  color: AppColors.fromHex('#FFBB34'),
                ),
              ),
            ),
          ),
          Expanded(
              child: ListView(
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            children: [
              RadioListTile(
                secondary: IconFont(IconNames.icon_balance),
                value: "balance",
                selected: false,
                activeColor: AppColors.fromHex('#FFBB34'),
                groupValue: _groupValue,
                controlAffinity: ListTileControlAffinity.trailing,
                title: Text(txt2,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.fromHex('#333333'),
                    )),
                subtitle: Text(
                  txt,
                  style: const TextStyle(
                    fontSize: 8,
                  ),
                ),
                onChanged: (String? value) {
                  setState(() {
                    _groupValue = value;
                  });
                },
              ),
              // const Divider(height: 1, color: Colors.grey),
              // RadioListTile(
              //   value: "alipay",
              //   title: Text("支付宝支付",
              //       style: TextStyle(
              //         fontSize: 12,
              //         color: AppColors.fromHex('#333333'),
              //       )),
              //   activeColor: AppColors.fromHex('#FFBB34'),
              //   secondary: IconFont(IconNames.icon_alipay),
              //   controlAffinity: ListTileControlAffinity.trailing,
              //   groupValue: _groupValue,
              //   onChanged: (String? value) {
              //     setState(() {
              //       _groupValue = value;
              //     });
              //   },
              // ),
              // const Divider(height: 1, color: Colors.grey),
              // RadioListTile(
              //   value: "wechat",
              //   title: Text("微信支付",
              //       style: TextStyle(
              //         fontSize: 12,
              //         color: AppColors.fromHex('#333333'),
              //       )),
              //   secondary: IconFont(IconNames.icon_we_chat),
              //   controlAffinity: ListTileControlAffinity.trailing,
              //   activeColor: AppColors.fromHex('#FFBB34'),
              //   groupValue: _groupValue,
              //   onChanged: (String? value) {
              //     setState(() {
              //       _groupValue = value;
              //     });
              //   },
              // ),
              Container(
                height: 20,
                color: Colors.transparent,
              ),
            ],
          )),
          Container(
            height: 60,
            padding: const EdgeInsets.all(10),
            child: YellowButtonWidget(
              text: '支付',
              width: double.infinity,
              onPressed: isSelected
                  ? () {
                      widget.OnPay(_groupValue!);
                    }
                  : null,
            ),
          )
        ],
      ),
    );

    return Container(
      child: Column(
        children: [
          Container(
            height: 40,
            width: double.infinity,
            margin: const EdgeInsets.only(
              left: 10,
              right: 5,
            ),
            child: Stack(
              children: [
                const Center(
                  child: Text(
                    "付款",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF36393D),
                      fontSize: 14,
                    ),
                  ),
                ),
                Positioned(
                    top: 0,
                    right: 0,
                    bottom: 0,
                    child: IconButton(
                      alignment: Alignment.centerRight,
                      icon: IconFont(
                        IconNames.icon_close,
                        size: 12,
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ))
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            margin: const EdgeInsets.only(bottom: 12),
            width: double.infinity,
            color: AppColors.fromHex('#14191E'),
            child: Center(
              child: Text(
                '您支付成功后，5分钟请发送Steam报价，卖家将在12小时内发货',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.fromHex('#FFFFFF'),
                ),
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.only(bottom: 20),
            child: Center(
              child: Text(
                '¥${widget.amount}',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 30,
                  color: AppColors.fromHex('#FFBB34'),
                ),
              ),
            ),
          ),
          RadioListTile(
            secondary: IconFont(IconNames.icon_balance),
            value: "balance",
            selected: false,
            activeColor: AppColors.fromHex('#FFBB34'),
            groupValue: _groupValue,
            controlAffinity: ListTileControlAffinity.trailing,
            title: Text(txt2,
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.fromHex('#333333'),
                )),
            subtitle: Text(
              txt,
              style: const TextStyle(
                fontSize: 8,
              ),
            ),
            onChanged: (String? value) {
              setState(() {
                _groupValue = value;
              });
            },
          ),
          const Divider(height: 1, color: Colors.grey),
          RadioListTile(
            value: "alipay",
            title: Text("支付宝支付",
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.fromHex('#333333'),
                )),
            activeColor: AppColors.fromHex('#FFBB34'),
            secondary: IconFont(IconNames.icon_alipay),
            controlAffinity: ListTileControlAffinity.trailing,
            groupValue: _groupValue,
            onChanged: (String? value) {
              setState(() {
                _groupValue = value;
              });
            },
          ),
          const Divider(height: 1, color: Colors.grey),
          RadioListTile(
            value: "wechat",
            title: Text("微信支付",
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.fromHex('#333333'),
                )),
            secondary: IconFont(IconNames.icon_we_chat),
            controlAffinity: ListTileControlAffinity.trailing,
            activeColor: AppColors.fromHex('#FFBB34'),
            groupValue: _groupValue,
            onChanged: (String? value) {
              setState(() {
                _groupValue = value;
              });
            },
          ),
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
                      widget.OnPay(_groupValue!);
                    }
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}

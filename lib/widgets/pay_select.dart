import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/yellow_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// 默认的付款弹出框高度
const double defaultPaySelectionHeight = 450;

class PaySelection extends StatefulWidget {
  const PaySelection({Key? key, required this.onPay, required this.amount})
      : super(key: key);

  final void Function(String payType) onPay;

  final String amount;

  @override
  _PaySelection createState() => _PaySelection();
}

class _PaySelection extends State<PaySelection> {
  String? _groupValue = "";

  bool get isSelected => _groupValue != null && _groupValue!.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<UserModel>(context);
    var txt = S.current.includeNonWithdrawalBalance +
        model.balance.toMoneyAsSymbol() +
        S.current.walletOrderWithdrawalBalance +
        model.cashBalance.toMoneyAsSymbol();
    var txt2 =
        S.current.balancePay + "（" + widget.amount.toMoneyAsSymbol() + "）";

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
                Center(
                  child: Text(
                    S.current.payment,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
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
                S.current.buyPaymentNotice,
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
                widget.amount.toMoneyAsSymbol(),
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
              text: S.current.pay,
              width: double.infinity,
              onPressed: isSelected
                  ? throttle(() async {
                      await Future.delayed(const Duration(milliseconds: 2000));
                      if (!mounted) {
                        return;
                      }
                      widget.onPay(_groupValue!);
                    })
                  : null,
            ),
          )
        ],
      ),
    );
  }
}

/// 函数节流
///
/// [func]: 要执行的方法
VoidCallback throttle(
  Future Function() func,
) {
  if (func == null) {
    return func;
  }
  bool enable = true;
  VoidCallback target = () {
    if (enable == true) {
      enable = false;
      func().then((_) {
        enable = true;
      });
    }
  };
  return target;
}

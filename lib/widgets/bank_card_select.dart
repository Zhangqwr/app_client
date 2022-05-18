import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/env_config.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/provider/current_locale.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/debounce_throttle.dart';
import 'package:cs2go_app/utils/extension_context_loading.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:cs2go_app/widgets/yellow_button.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

// 默认的弹出框高度
const double defaultSelectionHeight = 450;

class BankCardSelection extends StatefulWidget {
  const BankCardSelection(
      {Key? key,
      required this.bankList,
      required this.onConfirm})
      : super(key: key);

  final List<Bank> bankList;
  final void Function(int index) onConfirm;

  @override
  _BankCardSelection createState() => _BankCardSelection();
}

class _BankCardSelection extends State<BankCardSelection> {
  String? _groupValue = "1";
  bool get isSelected => _groupValue != null && _groupValue!.isNotEmpty;
  Bank? currentBank;

  @override
  Widget build(BuildContext context) {
    final user = context.read<UserModel>();

    List<Widget> selectionWidgets = <Widget>[];
    if(user.user!.bankCardNumber!=null){
      for (var element in widget.bankList) {
        if(element.id==user.user!.bankId){
          setState(() {
            currentBank = element;
          });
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
      selectionWidgets.add(
        RadioListTile(
          value: "1",
          title: Text(
              bankName + "(${user.user!.bankCardNumber!.substring(6)})",
              style: const TextStyle(
                fontSize: 12,
                color: Colors.black,
              )),
          activeColor: AppColors.primaryYellow,
          secondary: SizedBox(
              height: 30,
              width: 30,
              child: NetImage(url: currentBank?.icon)),
          controlAffinity: ListTileControlAffinity.trailing,
          groupValue: _groupValue,
          onChanged: (String? value) {
            setState(() {
              _groupValue = value!;
            });
          },
        ),
      );
    }

    selectionWidgets.add(
      ListTile(
        title: const Text("使用新卡提现",
            style: TextStyle(
              fontSize: 12,
              color: Colors.black,
            )),
          leading:SizedBox(
              height: 30,
              width: 30,
              child: NetImage(url: Env.envConfig.ossUrl+"/images/icons/payments/yinhangqia.png")),
        trailing: SizedBox(
            height: 12,
            width: 12,
            child: IconFont(
              IconNames.icon_details,
              color: '#424242',
              size: 12,
            )),
        onTap: (){
          NavigatorUtils.push(context, AddBankCardPageRoute(type: 1, bankList: []));
        },
      ),
    );
    selectionWidgets.add(const Divider(height: 1, color: Colors.grey));


    selectionWidgets.add(Container(
      height: 20,
      color: Colors.transparent,
    ));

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
                    S.current.bankCard,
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

          Expanded(
              child: ListView(
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            children: selectionWidgets,
          )),
          Container(
            height: 60,
            padding: const EdgeInsets.all(10),
            child: YellowButtonWidget(
              height: 37,
              text: "确认提现",
              width: double.infinity,
              onPressed: isSelected
                  ? debounce(() async {
                      widget.onConfirm(int.parse(_groupValue!));
                    })
                  : null,
            ),
          )
        ],
      ),
    );
  }
}

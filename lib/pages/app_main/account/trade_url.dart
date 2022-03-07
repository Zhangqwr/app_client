import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/widgets/my_wrap.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:settings_ui/settings_ui.dart';

class TradeUrl extends StatelessWidget {
  const TradeUrl({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<UserModel>(context);
    return MyWrap.myScaffold(
      "交易设置",
      context,
      MyWrap.mySettingsList(
        [
          SettingsTile(
              backgroundColor: AppColors.appBackground,
              title: model.user!.steamTradeUrl ?? ''),
        ],
      ),
    );
  }
}

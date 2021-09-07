import 'package:flutter/material.dart';
import 'package:app_client/constants/colors.dart';
import 'package:app_client/models/view_model/user_model.dart';
import 'package:app_client/widgets/my_wrap.dart';
import 'package:provider/provider.dart';
import 'package:settings_ui/settings_ui.dart';

class TradeUrl extends StatelessWidget {
  TradeUrl({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<UserModel>(context);
    return MyWrap.myScaffold(
      "交易设置",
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

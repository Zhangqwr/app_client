import 'package:flutter/material.dart';
import 'package:app_client/constants/colors.dart';
import 'package:app_client/models/view_model/user_model.dart';
import 'package:app_client/routes/navigator_util.dart';
import 'package:app_client/routes/routeName.dart';
import 'package:app_client/routes/routers.gr.dart';
import 'package:app_client/utils/log_utils.dart';
import 'package:app_client/widgets/my_wrap.dart';
import 'package:provider/provider.dart';
import 'package:settings_ui/settings_ui.dart';

class MsgSettingPage extends StatelessWidget {
  MsgSettingPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<UserModel>(context);
    return MyWrap.myScaffold(
      "交易设置",
      MyWrap.mySettingsList(
        [
          SettingsTile.switchTile(
            trailing: null,
            subtitleTextStyle: TextStyle(color: AppColors.settingTitle),
            backgroundColor: AppColors.appBackground,
            titleTextStyle: TextStyle(color: AppColors.settingTitle),
            switchValue: true,
            title: '降价推送',
            onToggle: (bool value) {  },
          ),
          SettingsTile.switchTile(
              subtitleTextStyle: TextStyle(color: AppColors.settingTitle),
              trailing: null,
              onToggle: (bool value) {  },
              titleTextStyle: TextStyle(color: AppColors.settingTitle),
              backgroundColor: AppColors.appBackground,
              title: '饰品到货推送', switchValue: true,),
        ],
      ),
    );
  }
}

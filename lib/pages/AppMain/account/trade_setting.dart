import 'package:flutter/material.dart';
import 'package:guard/constants/colors.dart';
import 'package:guard/models/view_model/user_model.dart';
import 'package:guard/routes/navigator_util.dart';
import 'package:guard/routes/routeName.dart';
import 'package:guard/utils/log_utils.dart';
import 'package:provider/provider.dart';
import 'package:settings_ui/settings_ui.dart';
import 'package:guard/widgets/my_wrap.dart';

class TradeSetting extends StatelessWidget {
  TradeSetting({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<UserModel>(context);
    bool allSee = model.user!.flag & 0x1 > 0;

    return MyWrap.myScaffold(
      "交易设置",
      MyWrap.mySettingsList(
        [
          SettingsTile(
            trailing: null,
            iosChevron: null,
            subtitleTextStyle: TextStyle(color: AppColors.settingTitle),
            backgroundColor: AppColors.appBackground,
            titleTextStyle: TextStyle(color: AppColors.settingTitle),
            title: 'VSN交易链接',
            onPressed: (context) {
              Log.e("账号资料");
              NavigatorUtils.pushNamed(context, RouteName.tradeUrlSettings);
            },
          ),
          SettingsTile(
              subtitleTextStyle: TextStyle(color: AppColors.settingTitle),
              trailing: null,
              iosChevron: null,
              titleTextStyle: TextStyle(color: AppColors.settingTitle),
              backgroundColor: AppColors.appBackground,
              title: '修改密码'),
          SettingsTile.switchTile(
            titleTextStyle: TextStyle(color: AppColors.settingTitle),
            subtitleTextStyle: TextStyle(color: AppColors.settingTitle),
            title: 'VSN库存公开',
            backgroundColor: AppColors.appBackground,
            switchValue: allSee,
            onToggle: (bool value) {
              Log.e("开关：公开库存");
              allSee = !allSee;
            },
          ),
        ],
      ),
    );
  }
}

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
          SettingsTile(
            trailing: null,
            iosChevron: null,
            subtitleTextStyle: TextStyle(color: AppColors.settingTitle),
            backgroundColor: AppColors.appBackground,
            titleTextStyle: TextStyle(color: AppColors.settingTitle),
            title: 'STEAM交易链接',
            onPressed: (context) {
              Log.e("账号资料");
              NavigatorUtils.pushNamed(context, RouteName.steamSettings);
            },
          ),
          SettingsTile(
            trailing: null,
            iosChevron: null,
            subtitleTextStyle: TextStyle(color: AppColors.settingTitle),
            backgroundColor: AppColors.appBackground,
            titleTextStyle: TextStyle(color: AppColors.settingTitle),
            title: '跳转到STEAM交易链接',
            onPressed: (context) {
              String title = Uri.encodeComponent("STEAM");
              String url =
              Uri.encodeComponent('https://steamcommunity.com/profiles/76561198962707321/tradeoffers/privacy');
              NavigatorUtils.push(
                  context, WebViewPageRoute(title: title, url: url));
            },
          ),
          SettingsTile(
            trailing: null,
            iosChevron: null,
            subtitleTextStyle: TextStyle(color: AppColors.settingTitle),
            backgroundColor: AppColors.appBackground,
            titleTextStyle: TextStyle(color: AppColors.settingTitle),
            title: '跳转到STEAM proxy交易链接',
            onPressed: (context) {
              String title = Uri.encodeComponent("STEAM");
              String url =
              Uri.encodeComponent('https://steamproxy.net/profiles/76561198962707321/tradeoffers/privacy');
              NavigatorUtils.push(
                  context, WebViewPageRoute(title: title, url: url));
            },
          ),
          SettingsTile(
            trailing: null,
            iosChevron: null,
            subtitleTextStyle: TextStyle(color: AppColors.settingTitle),
            backgroundColor: AppColors.appBackground,
            titleTextStyle: TextStyle(color: AppColors.settingTitle),
            title: '开始交易',
            onPressed: (context) {
              String title = Uri.encodeComponent("STEAM");
              String url =
              Uri.encodeComponent('https://steamcommunity.com/tradeoffer/new/?partner=111381661&token=J4m7Y_DL');
              NavigatorUtils.push(
                  context, WebViewPageRoute(title: title, url: url));
            },
          ),
          SettingsTile(
              subtitleTextStyle: TextStyle(color: AppColors.settingTitle),
              trailing: null,
              iosChevron: null,
              titleTextStyle: TextStyle(color: AppColors.settingTitle),
              backgroundColor: AppColors.appBackground,
              title: '修改密码'),
        ],
      ),
    );
  }
}

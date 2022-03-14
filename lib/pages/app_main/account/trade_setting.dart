import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/my_wrap.dart';
import 'package:flutter/material.dart';
import 'package:settings_ui/settings_ui.dart';

class TradeSetting extends StatelessWidget {
  const TradeSetting({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MyWrap.myScaffold(
      "交易设置",
      context,
      MyWrap.mySettingsList(
        [
          SettingsTile(
            trailing: null,
            iosChevron: null,
            subtitleTextStyle: const TextStyle(color: AppColors.settingTitle),
            backgroundColor: AppColors.appBackground,
            titleTextStyle: const TextStyle(color: AppColors.settingTitle),
            title: 'STEAM交易链接',
            onPressed: (context) {
              NavigatorUtils.pushNamed(context, RouteName.steamSettings);
            },
          ),
          SettingsTile(
            trailing: null,
            iosChevron: null,
            subtitleTextStyle: const TextStyle(color: AppColors.settingTitle),
            backgroundColor: AppColors.appBackground,
            titleTextStyle: const TextStyle(color: AppColors.settingTitle),
            title: '跳转到STEAM交易链接',
            onPressed: (context) {
              String title = Uri.encodeComponent("STEAM");
              String url = Uri.encodeComponent(
                  'https://steamcommunity.com/profiles/76561198962707321/tradeoffers/privacy');
              NavigatorUtils.push(
                  context,
                  WebViewPageRoute(
                      title: title,
                      url: url,
                      token: null,
                      initialCookies: SteamUtils.getSteamCookies()));
            },
          ),
          SettingsTile(
            trailing: null,
            iosChevron: null,
            subtitleTextStyle: const TextStyle(color: AppColors.settingTitle),
            backgroundColor: AppColors.appBackground,
            titleTextStyle: const TextStyle(color: AppColors.settingTitle),
            title: '跳转到STEAM proxy交易链接',
            onPressed: (context) {
              String title = Uri.encodeComponent("STEAM");
              String url = Uri.encodeComponent(
                  'https://steamproxy.net/profiles/76561198962707321/tradeoffers/privacy');
              NavigatorUtils.push(
                  context,
                  WebViewPageRoute(
                      title: title,
                      url: url,
                      token: null,
                      initialCookies: SteamUtils.getSteamCookies()));
            },
          ),
          SettingsTile(
            trailing: null,
            iosChevron: null,
            subtitleTextStyle: const TextStyle(color: AppColors.settingTitle),
            backgroundColor: AppColors.appBackground,
            titleTextStyle: const TextStyle(color: AppColors.settingTitle),
            title: '开始交易',
            onPressed: (context) {
              String title = Uri.encodeComponent("STEAM");
              String url = Uri.encodeComponent(
                  'https://steamcommunity.com/tradeoffer/new/?partner=111381661&token=J4m7Y_DL');
              NavigatorUtils.push(
                  context,
                  WebViewPageRoute(
                      title: title,
                      url: url,
                      token: null,
                      initialCookies: SteamUtils.getSteamCookies()));
            },
          ),
          const SettingsTile(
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

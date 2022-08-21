import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/myself/setting_push.dart';
import 'package:cs2go_app/pages/settings/about.dart';
import 'package:cs2go_app/pages/settings/account_setting.dart';
import 'package:cs2go_app/pages/settings/bind_phone_input_code.dart';
import 'package:cs2go_app/pages/settings/bind_phone_input_number.dart';
import 'package:cs2go_app/pages/settings/language_setting.dart';
import 'package:cs2go_app/pages/settings/steam_setting.dart';
import 'package:cs2go_app/pages/settings/system_setting.dart';
import 'package:cs2go_app/routes/auth_route_guard.dart';
import 'package:cs2go_app/routes/route_name.dart';

/*
设置有关页面的路由配置
 */
const settingsRoutes = <AutoRoute>[
  AutoRoute(
    path: RouteName.mySetting,
    page: SystemSettingPage,
  ),
  AutoRoute(
    path: RouteName.accountSetting,
    guards: [AuthGuard],
    page: AccountSettingPage,
  ),
  AutoRoute(
    path: RouteName.settingPushPage,
    guards: [AuthGuard],
    page: SettingPushPage,
  ),
  AutoRoute(
    path: RouteName.about,
    page: AboutPage,
  ),
  AutoRoute(
    path: RouteName.bindPhoneInputNumber,
    guards: [AuthGuard],
    page: BindPhoneInputNumberPage,
  ),
  AutoRoute(
    path: RouteName.bindPhoneInputCode,
    guards: [AuthGuard],
    page: BindPhoneInputCodePage,
  ),
  AutoRoute(
    path: RouteName.languageSetting,
    page: LanguageSetting,
  ),
  AutoRoute(
    path: RouteName.steamSetting,
    guards: [AuthGuard],
    page: SteamSettingPage,
  ),
];

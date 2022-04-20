import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/myself/setting_push.dart';
import 'package:cs2go_app/pages/settings/about.dart';
import 'package:cs2go_app/pages/settings/account_setting.dart';
import 'package:cs2go_app/pages/settings/bind_phone.dart';
import 'package:cs2go_app/pages/settings/language_setting.dart';
import 'package:cs2go_app/pages/settings/steam_setting.dart';
import 'package:cs2go_app/pages/settings/system_setting.dart';
import 'package:cs2go_app/routes/auth_route_guard.dart';
import 'package:cs2go_app/routes/event_tracker_auth_route_guard.dart';
import 'package:cs2go_app/routes/route_name.dart';

/*
设置有关页面的路由配置
 */
const settingsRoutes = <AutoRoute>[
  AutoRoute(
    path: RouteName.mySetting,
    guards: [AuthGuard, EventTrackerAutoGuard],
    page: SystemSettingPage,
  ),
  AutoRoute(
    path: RouteName.accountSetting,
    guards: [AuthGuard, EventTrackerAutoGuard],
    page: AccountSettingPage,
  ),
  AutoRoute(
    path: RouteName.settingPushPage,
    guards: [AuthGuard, EventTrackerAutoGuard],
    page: SettingPushPage,
  ),
  AutoRoute(
    path: RouteName.about,
    guards: [EventTrackerAutoGuard],
    page: AboutPage,
  ),
  AutoRoute(
    path: RouteName.bindPhone,
    guards: [AuthGuard, EventTrackerAutoGuard],
    page: BindPhonePage,
  ),
  AutoRoute(
    path: RouteName.languageSetting,
    guards: [AuthGuard, EventTrackerAutoGuard],
    page: LanguageSetting,
  ),
  AutoRoute(
    path: RouteName.steamSetting,
    guards: [AuthGuard, EventTrackerAutoGuard],
    page: SteamSettingPage,
  ),
];

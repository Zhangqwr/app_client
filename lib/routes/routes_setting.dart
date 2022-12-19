import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/customer_service/customer_service_center.dart';
import 'package:cs2go_app/pages/myself/setting_push.dart';
import 'package:cs2go_app/pages/settings/about.dart';
import 'package:cs2go_app/pages/settings/account_setting.dart';
import 'package:cs2go_app/pages/settings/auto_receive_setting.dart';
import 'package:cs2go_app/pages/settings/bind_phone_input_code.dart';
import 'package:cs2go_app/pages/settings/bind_phone_input_number.dart';
import 'package:cs2go_app/pages/settings/change_nickname.dart';
import 'package:cs2go_app/pages/settings/language_setting.dart';
import 'package:cs2go_app/pages/settings/msg_setting.dart';
import 'package:cs2go_app/pages/settings/steam_setting.dart';
import 'package:cs2go_app/pages/settings/system_setting.dart';
import 'package:cs2go_app/routes/auth_route_guard.dart';

abstract class SettingRouteNames {
  /// 我的设置
  static const String mySetting = '/setting';

  /// 账号设置
  static const String accountSetting = '/setting/account';
  static const String settingPushPage = '/setting/push';
  static const String about = '/setting/about';
  static const String bindPhoneInputNumber = '/setting/bind_phone_input_number';
  static const String bindPhoneInputCode = '/setting/bind_phone_input_code';

  /// 语言设置
  static const String languageSetting = '/setting/language';
  static const String steamSetting = '/setting/steam';

  /// 修改昵称
  static const String changeNickNamePage = '/setting/changeNickNamePage';
  static const String msgSetting = '/setting/msg';

  /// 客服中心
  static const String customerServiceCenter = '/customer_service';

  static const String autoReceiveSetting = '/setting/auto_receive';
}

/*
设置有关页面的路由配置
 */
const settingsRoutes = <AutoRoute>[
  AutoRoute(
    path: SettingRouteNames.mySetting,
    page: SystemSettingPage,
  ),
  AutoRoute(
    path: SettingRouteNames.accountSetting,
    guards: [AuthGuard],
    page: AccountSettingPage,
  ),
  AutoRoute(
    path: SettingRouteNames.settingPushPage,
    guards: [AuthGuard],
    page: SettingPushPage,
  ),
  AutoRoute(
    path: SettingRouteNames.about,
    page: AboutPage,
  ),
  AutoRoute(
    path: SettingRouteNames.bindPhoneInputNumber,
    guards: [AuthGuard],
    page: BindPhoneInputNumberPage,
  ),
  AutoRoute(
    path: SettingRouteNames.bindPhoneInputCode,
    guards: [AuthGuard],
    page: BindPhoneInputCodePage,
  ),
  AutoRoute(
    path: SettingRouteNames.languageSetting,
    page: LanguageSetting,
  ),
  AutoRoute(
    path: SettingRouteNames.steamSetting,
    guards: [AuthGuard],
    page: SteamSettingPage,
  ),
  AutoRoute(
      path: SettingRouteNames.changeNickNamePage,
      guards: [AuthGuard],
      page: ChangeNickNamePage),
  AutoRoute(
      path: SettingRouteNames.msgSetting,
      guards: [AuthGuard],
      page: MsgSettingPage),
  AutoRoute(
      path: SettingRouteNames.customerServiceCenter,
      page: CustomerServiceCenter),
  AutoRoute(
    path: SettingRouteNames.autoReceiveSetting,
    page: AutoReceiveSetting,
  ),
];

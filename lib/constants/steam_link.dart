import 'package:cs2go_app/api/api_config.dart';

abstract class SteamLink {
  /// Steam基础域名
  static String steamBaseDomain = "https://steamcommunity.com";

  /// Steam商店域名（通过Steam商店登录使用到的域名，用于Cookie失效，更新Cookie）
  static String steamStoreDomain = "https://store.steampowered.com";

  /// 登陆入口页
  static String login = "${ApiConfig.baseURL}/api/login/steam";

  /// 处理登陆页
  static String processLogin =
      "${ApiConfig.baseURL}/api/login/steam/processlogin";

  /// steam web登陆页
  static String steamWebLoginPrefix = "https://steamcommunity.com/login/home";
  static String steamWebLogin =
      "https://steamcommunity.com/login/home/?from=need_steam_login";

  /// 获取apikey的链接
  static String apikey = "https://steamcommunity.com/dev/apikey";

  /// 无apikey时，用户手动填写和生成后跳转的页面，可获取apikey
  static String registerApiKey = "https://steamcommunity.com/dev/registerkey";

  static String tradeOfferLink =
      "https://steamcommunity.com/tradeoffer/new/?partner";
  static String eligibilityCheckLink =
      "https://steamcommunity.com/market/eligibilitycheck";
  static String profileLink = "https://steamcommunity.com/profiles/";
}

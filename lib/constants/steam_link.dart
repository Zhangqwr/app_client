import 'package:cs2go_app/api/api_config.dart';

abstract class SteamLink {
  /// 登陆入口页
  static String login = ApiConfig.baseURL + "/api/login/steam";

  /// 处理登陆页
  static String processLogin =
      ApiConfig.baseURL + "/api/login/steam/processlogin";

  /// steam web登陆页
  static String steamWebLogin =
      "https://steamcommunity.com/login/home/?from=need_steam_login";

  /// 获取apikey的链接 https://steamcommunity.com/dev/apikey
  static String apikey = "https://steamcommunity.com/dev/apikey";
}

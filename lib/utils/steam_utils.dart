import 'package:cs2go_app/utils/flutter_log.dart';

/// Steam 相关工具函数
abstract class SteamUtils {
  static String buildImage({required String withToken}) {
    if (withToken != "" && withToken != "null") {
      return "https://steamcommunity-a.akamaihd.net/economy/image/" + withToken;
    }
    return "";
  }

  static String buildImage2({required String? withToken}) {
    if (withToken != null && withToken != "") {
      return "https://steamcommunity-a.akamaihd.net/economy/image/" + withToken;
    }
    return "";
  }
}

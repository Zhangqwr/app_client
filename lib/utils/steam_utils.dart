/// Steam 相关工具函数
abstract class SteamUtils {
  static String buildImage({required String withToken}) {
    if (withToken != "" && withToken != "null") {
      return "https://steamcommunity-a.akamaihd.net/economy/image/" + withToken;
    }
    return "";
  }
}

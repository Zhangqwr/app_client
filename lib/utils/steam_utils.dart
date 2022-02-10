/// Steam 相关工具函数
abstract class SteamUtils {
  static buildImage({required String withToken}) {
    return "https://steamcommunity-a.akamaihd.net/economy/image/" + withToken;
  }
}

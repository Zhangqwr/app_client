import 'package:openapi/openapi.dart';

extension Convenient on SteamInventory {
  /// 封面
  get cover {
    return "https://steamcommunity-a.akamaihd.net/economy/image/" +
        (iconUrlLarge ?? iconUrl) +
        "/100fx66f";
  }
}

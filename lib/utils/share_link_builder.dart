import 'package:cs2go_app/env_config.dart';
import 'package:cs2go_app/extensions/string.dart';

class ShareLinkBuilder {
  static String buildMarketCategoryLink(String marketHashName) {
    return "${Env.envConfig.webBaseUrl}/market/spu/page?name=${marketHashName.asUriQuery}";
  }

  static String buildMarketAppAssetLink(String asset, String? hashName) {
    String url =
        "${Env.envConfig.webBaseUrl}/market/sku/page?appAsset=${asset.asUriQuery}";
    if (hashName != null) {
      url += "&hashName=${hashName.asUriQuery}";
    }
    return url;
  }

  static String buildMarketSteamAssetItemLink(String asset) {
    return "${Env.envConfig.webBaseUrl}/market/sku/page?steamAppAsset=${asset.asUriQuery}";
  }
}

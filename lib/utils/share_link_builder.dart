import 'package:cs2go_app/env_config.dart';

class ShareLinkBuilder {
  static String buildMarketCategoryLink(String marketHashName) {
    return "${Env.envConfig.webBaseUrl}/market/spu/page?name=${Uri.encodeComponent(marketHashName)}";
  }

  static String buildMarketAppAssetLink(String asset) {
    return "${Env.envConfig.webBaseUrl}/market/sku/page?appAsset=${Uri.encodeComponent(asset)}";
  }

  static String buildMarketSteamAssetItemLink(String asset) {
    return "${Env.envConfig.webBaseUrl}/market/sku/page?steamAppAsset=${Uri.encodeComponent(asset)}";
  }
}

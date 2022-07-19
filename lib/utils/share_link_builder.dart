import 'package:cs2go_app/env_config.dart';

class ShareLinkBuilder {
  static String buildMarketCategoryLink(String marketHashName) {
    return "${Env.envConfig.webBaseUrl}/share/market-category/${Uri.encodeComponent(marketHashName)}";
  }

  static String buildMarketItemLink(String marketHashName) {
    return "${Env.envConfig.webBaseUrl}/share/market-item/${Uri.encodeComponent(marketHashName)}";
  }
}

import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:openapi/openapi.dart';

/*
扩展对SteamItem的有效性检查
*/
extension EffectiveCheck on SteamItem {
  // 获取需要展示的物品图片
  String get showIconUrl {
    return SteamUtils.buildImage(withToken: imgUrl ?? '');
  }

  // 展示的在售最低价
  String get showMinSellPrice {
    if (localMinSellPrice == null) {
      return '-';
    }
    return localMinSellPrice.toString();
  }

  // 展示的求购最高价
  String get showMaxWantedPrice {
    if (localMaxWantedPrice == null) {
      return '-';
    }
    return localMaxWantedPrice.toString();
  }
}

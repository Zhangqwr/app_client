import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:openapi/openapi.dart';

/*
扩展对SteamItem的有效性检查
*/
extension EffectiveCheck on SteamItem {
  // 获取需要展示的物品图片
  String get showIconUrl {
    Flog(SteamUtils.buildImage(withToken: iconUrlLarge ?? iconUrl ?? ''));
    return SteamUtils.buildImage(withToken: iconUrlLarge ?? iconUrl ?? '');
  }

  // 是否有磨损度（没有的时候，不用显示磨损条）
  bool get hadExterior {
    return exterior != null;
  }

  // 具体的磨损值（需要显示磨损度时才有效）
  double get realExteriorValue {
    return exteriorValue != null ? exteriorValue!.toDouble() : 0;
  }

  // 展示的在售最低价
  String get showMinSellPrice {
    if (minSellPrice == null) {
      return '-';
    }
    return minSellPrice.toString();
  }

  // 展示的求购最高价
  String get showMaxWantedPrice {
    if (maxWantedPrice == null) {
      return '-';
    }
    return maxWantedPrice.toString();
  }
}

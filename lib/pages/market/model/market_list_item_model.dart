import 'package:cs2go_app/models/model_extension/extension_steam_item.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_cover.dart';
import 'package:openapi/openapi.dart';

class MarketListItemModel implements AccessoryCoverData {
  SteamItem base;

  MarketListItemModel(this.base);

  /// 接口数据
  // 当前价格
  num? get retailPrice {
    return base.referencePrice;
  }

  // 价格百分比（当前价格相对与steam价格的比例）
  num? get pricePercentage {
    num? currentPrice = base.referencePrice;
    num? steamPrice = base.steamPrice;
    // 当前价格无效
    if (currentPrice == null || currentPrice == 0) {
      return null;
    }
    // steam价格无效
    if (steamPrice == null || steamPrice == 0) {
      return null;
    }
    // 两者相等不计算
    if (currentPrice == steamPrice) {
      return null;
    }

    num percent = currentPrice / steamPrice;
    if (percent > 1) {
      percent = percent - 1;
    } else {
      percent = 0 - (1 - percent);
    }

    return percent;
  }

  /// 价格百分比显示内容
  String? get pricePercentageStr {
    var percent = pricePercentage;
    if (percent == null) {
      return null;
    }

    String result = (percent * 100).toStringAsFixed(2) + '%';
    return result;
  }

  /// 价格百分比颜色
  String get pricePercentageColor {
    var percent = pricePercentage;
    // 基本不会出现
    if (percent == null) {
      return "#FFFFFF";
    }
    if (percent > 0) {
      return "#FF6800";
    } else {
      return "#30AF50";
    }
  }

  /// AccessoryCoverData封面相关数据

  /// 封面
  @override
  String get cover {
    return base.showIconUrl;
  }

  /// 磨损文字
  @override
  String? get abrasionText {
    return base.exterior;
  }

  /// 品质文字
  @override
  String? get rarityStr {
    return base.rarity;
  }

  /// 类别文字
  @override
  String? get qualityStr {
    return base.quality;
  }

  @override
  int? get sellVolume => base.sellVolume;
}

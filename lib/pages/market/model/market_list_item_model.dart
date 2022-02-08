import 'package:common_utils/common_utils.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/widgets/accessory.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

class MarketListItemModel implements AccessoryCoverData {
  Market base;

  MarketListItemModel(this.base);

  /// 接口数据
  // 当前价格
  num? get retailPrice {
    return base.price;
  }

  // 价格百分比（当前价格相对与steam价格的比例）
  num? get pricePercentage {
    num? currentPrice = base.price;
    num? steamPrice = null;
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
    var iconUrl = base.iconUrlLarge;
    if (iconUrl == null) {
      iconUrl = base.iconUrl;
    }
    if (iconUrl != null) {
      return "https://steamcommunity-a.akamaihd.net/economy/image/" + iconUrl;
    }
    return "";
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
}

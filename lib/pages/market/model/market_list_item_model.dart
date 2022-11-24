import 'package:cs2go_app/models/model_extension/extension_steam_item.dart';
import 'package:cs2go_app/utils/ornaments_display.dart';
import 'package:cs2go_app/utils/quality_acronym.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_cover.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

class MarketListItemModel implements AccessoryCoverData {
  SteamItem base;

  MarketListItemModel(this.base);

  // 价格百分比（当前价格相对与steam价格的比例）
  num? get pricePercentage {
    num? currentPrice = base.localReferencePrice;
    num? steamPrice = base.localSteamPrice;
    // 当前价格无效
    if (currentPrice <= 0) {
      return null;
    }
    // steam价格无效
    if (steamPrice <= 0) {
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

  // 价格百分比（当前最小在售价格相对与steam价格的比例）
  num? get minSellPricePercentage {
    num? currentPrice = base.localMinSellPrice;
    num? steamPrice = base.localSteamPrice;
    // 当前价格无效
    if (currentPrice <= 0) {
      return null;
    }
    // steam价格无效
    if (steamPrice <= 0) {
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
    // 暂时屏蔽价格百分比功能
    var percent = pricePercentage;
    if (percent == null) {
      return null;
    }

    String result = (percent * 100).toStringAsFixed(2) + '%';
    return result.isNotEmpty ? null : result;
  }

  /// Steam价格百分比显示内容
  String? get steamPricePercentageStr {
    var percent = minSellPricePercentage;
    if (percent == null) {
      return null;
    }

    String result = (percent * 100).toStringAsFixed(2) + '%';
    return result.isNotEmpty ? result : null;
  }

  /// 价格百分比颜色
  String get pricePercentageColor {
    var percent = pricePercentage;
    // 基本不会出现
    if (percent == null) {
      return "#FFFFFF";
    }
    if (percent > 0) {
      return "#30AF50";
    } else {
      return "#FF6800";
    }
  }

  /// minSellPrice、steam价格百分比颜色
  String get steamPricePercentageColor {
    var percent = minSellPricePercentage;
    // 基本不会出现
    if (percent == null) {
      return "#FFFFFF";
    }
    if (percent > 0) {
      return "#30AF50";
    } else {
      return "#FF6800";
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
  String? get abrasionText => base.exteriorShort;

  /// 磨损颜色
  @override
  Color? get abrasionColor =>
      showAbrasionColor(base.marketHashName, base.exteriorColor);

  /// 品质文字
  @override
  String? get rarityColorStr {
    return base.rarityColor;
  }

  /// 改名信息
  @override
  String? get nameFlag => null;

  /// 类别文字
  @override
  String? get qualityStr => showQialityAcronym(base.quality);

  /// 类别颜色
  @override
  String? get qualityColor => base.qualityColor;
}

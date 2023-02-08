import 'dart:convert';

import 'package:cs2go_app/pages/level_details/model/goods_detail_data.dart';
import 'package:cs2go_app/pages/level_details/model/market_description.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:openapi/openapi.dart';

/// 未上架的物品详情
class GoodsDetailDataSteamInventory with GoodsDetailData {
  final SteamInventory base;

  GoodsDetailDataSteamInventory(this.base) {
    // 解析描述信息列表
    try {
      List<dynamic> filterJsonList =
          jsonDecode(this.base.descriptions ?? '') as List;
      this.customDescriptionsList = getMarketDescriptionList(filterJsonList);
    } catch (e) {}
  }

  @override
  Object get originalData => base;

  @override
  int? get accountId => null;

  @override
  String get appAsset => base.appAsset ?? '';

  @override
  String? get exterior => base.exterior;

  @override
  double? get exteriorValue =>
      base.exteriorValue != null ? base.exteriorValue!.toDouble() : null;

  @override
  String? get nameFlag => base.nameFlag;

  @override
  bool get hadSticker => base.stickerJson?.isNotEmpty ?? false;

  @override
  bool get isCanBuy => false;

  @override
  String? get marketHashName => base.marketHashName;

  @override
  String? get categoryType => base.categoryType;

  @override
  String? get name => base.localMarket;

  @override
  int? get paintIndex {
    if (base.paintIndex == null || base.paintIndex == 0) {
      return null;
    }
    return base.paintIndex;
  }

  @override
  int? get paintSeed {
    if (base.paintSeed == null || base.paintSeed == 0) {
      return null;
    }
    return base.paintSeed;
  }

  @override
  num? get price => null;

  @override
  String get currencyLocal => base.currencyLocal ?? "-";

  @override
  String get currency => base.currencyLocal ?? "-";

  @override
  int? get viewStatus => base.viewStatus;

  @override
  String get showIconUrl => SteamUtils.buildImage(withToken: base.imgUrl ?? '');

  @override
  List<SteamInventorySticker> get stickerJson =>
      base.stickerJson?.toList() ?? [];

  @override
  String? get userAvatar => null;

  @override
  String? get userName => null;

  @override
  String? get view2d => base.view2d;

  @override
  String? get view2dPositive => base.view2dPositive;

  @override
  String? get view2dOpposite => base.view2dOpposite;

  @override
  String? get actionLink => base.actionLink;

  @override
  bool get isCharacter => base.categoryType == 'Type_CustomPlayer';

  @override
  List<MarketDescription>? get descriptionsList => customDescriptionsList;

  /// 描述信息列表
  List<MarketDescription>? customDescriptionsList;

  @override
  String? get phaseName => base.phaseName;

  @override
  bool get isNotUserGoods => true;
}

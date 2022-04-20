import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:openapi/openapi.dart';

/*
扩展对Market的有效性检查
*/
extension EffectiveCheck on Market {
  // 是否有贴纸
  bool get hadSticker {
    return stickerJson.isNotEmpty;
  }

  // 是否有图案模板
  bool get hadPaintSeed {
    return paintSeed != null && paintSeed != 0;
  }

  // 是否有皮肤编号
  bool get hadPaintIndex {
    return paintIndex != null && paintIndex != 0;
  }

  // 获取需要展示的物品图片
  String get showIconUrl {
    return SteamUtils.buildImage(withToken: imgUrl ?? '');
  }

  // 是否有磨损度（没有的时候，不用显示磨损条）
  bool get hadExterior {
    return exteriorValue != null;
  }

  // 具体的磨损值（需要显示磨损度时才有效）
  double get realExteriorValue {
    return exteriorValue != null ? exteriorValue!.toDouble() : 0;
  }

  // 是否可以购买
  bool get isCanBug {
    return status == 1;
  }

  // 是否是探员
  bool get isCharacter {
    return categoryType == 'Type_CustomPlayer';
  }

  // 是否是用户上架商品
  bool get isNotUserGoods {
    return !(type == 0);
  }
}

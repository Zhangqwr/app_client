import 'package:openapi/openapi.dart';

/*
扩展对Order的有效性检查
*/
extension EffectiveCheck on Order {
  // 订单对应的物品的款式名称
  String? get itemPhaseName {
    return itemSnap?.phaseName;
  }

  // 订单对应的物品的款式颜色
  String? get itemPhaseColor {
    return itemSnap?.phaseColor;
  }
}

/// 物品改价事件
/// 发送：在架物品改价成功后
class ModifyPriceEvent {
  final List<String> appAssets;

  ModifyPriceEvent(this.appAssets);
}

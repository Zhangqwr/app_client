enum OrderType {
  /// 商场购买
  market,

  /// 求购
  want
}

extension OrderTypeExtension on OrderType {
  static OrderType? getByNum(int? num) {
    if (num == 3 || num == 6) {
      return OrderType.market;
    } else if (num == 5) {
      return OrderType.want;
    }
    return null;
  }
}

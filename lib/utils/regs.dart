abstract class Regs {
  /// 价格正则
  /// 整数部分：1-9开头任意位或一位0开头
  /// 小数部分：可有可无，有的话满足 . 开始，后跟一位或两位小数
  static RegExp get price => RegExp(r'^(([1-9]\d*)|([0]{1}))(\.\d{0,2})?$');

  /// 带货币标识的价格
  static RegExp get priceWithCurrencyIdentifier =>
      RegExp(r'^[\$￥€฿]?(([1-9]\d*)|([0]{1}))(\.\d{0,2})?');

  /// 整数校验规则
  static RegExp get integer => RegExp(r'((^[1-9]\d*)|(^[0]{1}))');

  /// 货币标识
  static RegExp get currencyIdentifier => RegExp(r'[\$￥€฿]');
}

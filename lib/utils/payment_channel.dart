/// 客户端支持的支付方式
/// 0-余额 1-支付宝 2-微信支付 3-苹果支付 4-pay solution 5-银行 6-不可提现余额 7-可提现余额 8-pay solution true money 9-其他
/// 枚举顺序严格按照上面的编号书写
enum PayChannel {
  balance,
  alipay,
  wechat,
  applePay,
  paySolution,
  bank,
  freezeBalance,
  withdrawBalance,
  paySolutionTrueMoney,
}

extension Api on List<PayChannel> {
  /// 将PayChannel数组转换成字符串参数
  String get asParameter => map((e) => PayChannel.values.indexOf(e)).join(",");
}

abstract class ServerErrorCode {
  /// Steam交易链接错误
  static int invalidSteamTradeLink = 30004;

  /// steam cookie失效，需要更新cookie
  static int invalidSteamCookie = 30005;

  /// steam api key 错误
  static int invalidSteamApiKey = 30006;

  /// 购买失败：商品不存在
  static int invalidBuyErr = 31001;

  /// 购买失败：余额不足
  static int buyNoMoney = 21001;

  /// 求购商品已存在
  static int wantbuyItemExistence = 40001;

  /// 有正在进行中的订单，无法取消
  static int wantBuyHand = 40003;
}

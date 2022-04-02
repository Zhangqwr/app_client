abstract class ServerErrorCode {
  /// 账户封禁
  static int accountForbidden = 70001;

  /// 库存满
  static int inventoryNoBuffer = 70002;

  /// 订单满
  static int orderNoBuffer = 70003;

  /// 订单满
  static int tradeOfferNoBuffer = 70004;

  /// 店铺封禁
  static int shopForbidden = 70005;

  /// 供应功能封禁
  static int offerForbidden = 70005;

  /// steam 库存未公开
  static int steamInventoryNotPublic = 70005;

  /// 存在太多未支付
  static int paymentNoBuffer = 70005;

  /// 余额不足
  static int balanceDeficient = 70005;

  /// 余额不足
  static int steamUntradable = 70005;

  /// 购买封禁。
  /// TODO: 确认以上代码值 👆👆👆
  static int buyForbidden = 21002;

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

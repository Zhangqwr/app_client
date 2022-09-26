abstract class ServerErrorCode {
  /// 库存满
  static int inventoryNoBuffer = 70002;

  /// TODO: 确认以上代码值 👆👆👆

  /// 服务器无法处理
  static int cannotHandle = 10000;

  /// 服务器出错
  static int serverError = 10001;

  /// 账户封禁
  static int accountForbidden = 20007;

  /// 订单（作为买家，待收货状态的订单）满
  static int orderNoBuffer = 41007;

  /// 待报价订单过多
  static int tradeOfferNoBuffer = 41006;

  /// 店铺封禁
  static int shopForbidden = 22001;

  /// 供应功能封禁
  static int offerForbidden = 40004;

  /// steam 库存未公开
  static int steamInventoryNotPublic = 30008;

  /// steam 交易状态不对
  static int steamUntradable = 30011;

  /// 对方steam 交易状态不对
  static int partnerSteamUntradable = 30013;

  /// 注册时间获取失败
  static int steamRegisterTimeUnavailable = 30014;

  /// 没有绑定令牌
  static int steamHasNoGuard = 30015;

  /// 存在太多未支付
  static int paymentNoBuffer = 41005;

  /// 余额不足
  static int balanceDeficient = 21001;

  /// 购买封禁。
  static int buyForbidden = 31002;

  /// Steam交易链接错误
  static int invalidSteamTradeLink = 30007;

  /// steam cookie失效，需要更新cookie
  static int invalidSteamCookie = 30005;

  /// steam api key 错误
  static int invalidSteamApiKey = 30006;

  /// steam 3 大项信息是否完整
  static int invalidSteamInfo = 10009;

  /// 购买失败：商品不存在
  static int marketNotExist = 31001;

  /// 商品已售出
  static int marketAlreadySell = 31004;

  /// 购买失败：余额不足
  static int buyNoMoney = 21001;

  /// 求购商品已存在
  static int wantbuyItemExistence = 40001;

  /// 有正在进行中的订单，无法取消
  static int wantBuyHand = 40003;

  /// 求购不存在
  static int wantNotExist = 40002;

  /// 订单不存在
  static int orderNotExist = 41003;

  /// 当日提现订单过多
  static int withdrawTooMany = 41009;
}

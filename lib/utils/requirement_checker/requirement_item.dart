part of requirement_checker;

enum RequirementItem {
  /// 服务器提示信息
  serverMessage,

  /// 是否处于登录状态
  login,

  /// 账户是否未被封禁
  account,

  /// 购买功能是否未被封禁
  buy,

  /// 供应功能是否未被封禁
  offer,

  /// steam api key是否有效
  steamApiKey,

  /// 交易链接是否有效
  steamTradeLink,

  /// steam库存是否公开
  steamInventoryPublic,

  /// steam注册时间是否可得
  steamRegisterTime,

  /// steam的三大信息
  steamAllInfo,

  /// steam cookie是否处于有效期
  steamCookie,

  /// steam 交易状态是否正常
  steamTradeAble,

  /// 对方steam 交易状态是否正常
  partnerSteamTradeAble,

  /// steam令牌
  steamGuard,

  /// 库存空间是否充足
  inventoryBuffer,

  /// 允许下的订单数量是否充足
  orderCountBuffer,

  /// 当日允许的提现订单数量是否充足
  withdrawCountBuffer,

  /// 允许存在的等待报价数量是否充足
  tradeOfferBuffer,

  /// 一个饰品只能有一个求购
  accessoryWantBuffer,

  /// 允许存在的等待支付的数量是否充足
  waitingPayBuffer,

  /// 店铺是否被封禁。⚠️ 通过接口验证
  shop,

  /// 店铺是否离线。⚠️ 通过接口验证
  shopOffline,

  /// 在售的数量buffer
  shopSellingBuffer,

  /// 钱包余额
  balance,

  /// 可提现余额
  cashBalance,

  /// 物品不存在
  marketNotExist,

  /// 求购不存在
  wantNotExist,

  /// 订单不存在
  orderNotExist,

  /// 是否绑定手机号
  phoneBinding,

  /// 提示服务器消息，用于兜底处理
  justPrompt,
}

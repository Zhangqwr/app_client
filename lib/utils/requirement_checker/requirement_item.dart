part of requirement_checker;

enum RequirementItem {
  /// 是否处于登录状态
  login,

  /// 账户是否未被封禁
  account,

  /// 店铺是否未被封禁。⚠️ 通过接口验证
  shop,

  /// steam api key是否有效
  steamApiKey,

  /// 交易链接是否有效
  steamTradeLink,

  /// steam库存是否公开
  steamInventory,

  /// steam cookie是否处于有效期
  steamCookie
}

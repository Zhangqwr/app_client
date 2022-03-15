part of requirement_checker;

enum RequirementItem {
  /// 账户状态：封禁或正常
  account,

  /// 店铺状态：封禁或正常
  shop,

  /// steam api key
  steamApiKey,

  /// 交易链接
  steamTradeLink,

  /// steam库存：公开or not
  steamInventory,
}

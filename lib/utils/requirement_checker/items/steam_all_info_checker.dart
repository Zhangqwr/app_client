part of requirement_checker;

/// steam的混合校验。包含apikey 交易链接 库存公开
class SteamAllInfoChecker implements RequirementItemChecker<DialogPopValue?> {
  @override
  bool get isHeavy => false;

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    if (response != null) {
      try {
        return response.serverCode == ServerErrorCode.invalidSteamApiKey ||
            response.serverCode == ServerErrorCode.invalidSteamTradeLink ||
            response.serverCode == ServerErrorCode.steamInventoryNotPublic;
      } catch (_) {
        return false;
      }
    }
    return defaultUserModel.login() &&
        (!defaultUserModel.steamInventoryVisibilityIsEffective ||
            !defaultUserModel.steamApiKeyIsEffective ||
            !defaultUserModel.steamTradeUrlIsEffective);
  }

  @override
  Future<DialogPopValue?> process(BuildContext context) {
    return presentSellSteamAllInfoNotMatchDialog(context);
  }
}

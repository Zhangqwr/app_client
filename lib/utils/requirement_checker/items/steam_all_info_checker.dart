part of requirement_checker;

/// steam的混合校验。包含apikey 交易链接 库存公开
class SteamAllInfoChecker implements RequirementItemChecker<DialogPopValue?> {
  @override
  bool get isHeavy => false;

  @override
  String get eventTrackerReason => realErrorReason ?? '';

  String? realErrorReason;

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    bool invalidSteamApiKey = false;
    bool invalidSteamTradeLink = false;
    bool steamInventoryNotPublic = false;
    if (response != null) {
      try {
        invalidSteamApiKey =
            response.serverCode == ServerErrorCode.invalidSteamApiKey;
        invalidSteamTradeLink =
            response.serverCode == ServerErrorCode.invalidSteamTradeLink;
        steamInventoryNotPublic =
            response.serverCode == ServerErrorCode.steamInventoryNotPublic;
      } catch (_) {}
    } else {
      if (defaultUserModel.login()) {
        invalidSteamApiKey = !defaultUserModel.steamApiKeyIsEffective;
        invalidSteamTradeLink = !defaultUserModel.steamTradeUrlIsEffective;
        steamInventoryNotPublic =
            !defaultUserModel.steamInventoryVisibilityIsEffective;
      }
    }

    /// 对应错误原因
    if (invalidSteamApiKey) {
      realErrorReason = "steam_error_api_key";
    }
    if (invalidSteamTradeLink) {
      realErrorReason = "steam_error_trade_link";
    }
    if (steamInventoryNotPublic) {
      realErrorReason = "steam_error_not_public";
    }

    return invalidSteamApiKey ||
        invalidSteamTradeLink ||
        steamInventoryNotPublic;
  }

  @override
  Future<DialogPopValue?> process(
      BuildContext context, BusinessTypeEnum? forBusiness) {
    EventTracker.unifiedReporting("check_fail_reason", {
      "business": forBusiness.toString(),
      "reason": this.eventTrackerReason,
    });
    return presentSellSteamAllInfoNotMatchDialog(context);
  }
}

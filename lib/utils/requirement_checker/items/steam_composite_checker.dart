part of requirement_checker;

/// steam的混合校验。包含apikey 交易链接 库存公开
class SteamCompositeChecker implements RequirementItemChecker<DialogPopValue?> {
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
    final user = defaultUserModel.user;
    return user != null &&
        (user.steamApiKey == null ||
            user.steamApiKey!.isEmpty ||
            user.steamTradeUrl == null ||
            user.steamTradeUrl!.isEmpty ||
            user.steamInventoryVisibility != 3);
  }

  @override
  Future<DialogPopValue?> process(BuildContext context) {
    return presentSteamCompositeInvalidDialog(context);
  }
}

part of requirement_checker;

class SteamTradeAbleChecker implements RequirementItemChecker<DialogPopValue?> {
  @override
  bool get isHeavy => false;

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    if (response != null) {
      return response.serverCode == ServerErrorCode.partnerSteamUntradable ||
          response.serverCode == ServerErrorCode.steamUntradable;
    }
    return false;
  }

  @override
  Future<DialogPopValue?> process(BuildContext context) {
    return presentSteamUnTradAbleDialog(context);
  }
}

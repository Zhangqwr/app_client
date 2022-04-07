part of requirement_checker;

class SteamTradableChecker implements RequirementItemChecker<bool?> {
  @override
  bool get isHeavy => false;

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    if (response != null) {
      return response.serverCode == ServerErrorCode.steamUntradable;
    }
    return false;
  }

  @override
  Future<bool?> process(BuildContext context) {
    return presentSteamUnTradAbleDialog(context);
  }
}

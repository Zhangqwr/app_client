part of requirement_checker;

class SteamRegisterTimeChecker
    implements RequirementItemChecker<DialogPopValue?> {
  @override
  bool get isHeavy => false;

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    if (response != null) {
      try {
        return response.serverCode ==
            ServerErrorCode.steamRegisterTimeUnavailable;
      } catch (_) {}
    }
    return false;
  }

  @override
  Future<DialogPopValue?> process(BuildContext context) async {
    presentSteamRegisterTimeUnavailableDialog(context);
    return null;
  }
}

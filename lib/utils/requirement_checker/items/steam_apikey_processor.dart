part of requirement_checker;

class SteamApiKeyProcessor
    implements RequirementItemProcessor<DialogPopValue?> {
  @override
  bool canProcess({required RequirementItem item}) {
    return item == RequirementItem.steamApiKey;
  }

  @override
  bool get isHeavy => false;

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    if (response != null) {
      try {
        return response.serverCode == ServerErrorCode.invalidSteamApiKey;
      } catch (_) {
        return false;
      }
    }
    return false;
  }

  @override
  Future<DialogPopValue?> process(BuildContext context) {
    return presentSteamApiKeyInvalidDialog(context);
  }
}

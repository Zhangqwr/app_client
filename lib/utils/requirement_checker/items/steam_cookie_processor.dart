part of requirement_checker;

/// steam cookie 检查
class SteamCookieProcessor
    implements RequirementItemProcessor<DialogPopValue?> {
  @override
  bool canProcess({required RequirementItem item}) {
    return item == RequirementItem.steamCookie;
  }

  @override
  bool get isHeavy => false;

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    if (response != null) {
      try {
        return response.serverCode != ServerErrorCode.invalidSteamCookie;
      } catch (_) {
        return false;
      }
    }

    return false;
  }

  @override
  Future<DialogPopValue?> process(BuildContext context) {
    return presentSteamCookieInvalidDialog(context);
  }
}

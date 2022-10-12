part of requirement_checker;

/// 检查Steam Api Key
class SteamApiKeyChecker implements RequirementItemChecker<DialogPopValue?> {
  @override
  bool get isHeavy => false;

  @override
  String get eventTrackerReason => 'steam_error_api_key';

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
  Future<DialogPopValue?> process(
      BuildContext context, BusinessTypeEnum? forBusiness) {
    EventTracker.unifiedReporting("check_fail_reason", {
      "business": forBusiness.toString(),
      "reason": this.eventTrackerReason,
    });
    return presentSteamApiKeyInvalidDialog(context);
  }
}

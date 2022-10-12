part of requirement_checker;

class SteamGuardChecker implements RequirementItemChecker<bool?> {
  @override
  String get eventTrackerReason => "steam_error_no_guard";

  @override
  bool get isHeavy => false;

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    if (response != null) {
      try {
        return response.serverCode == ServerErrorCode.steamHasNoGuard;
      } catch (_) {
        return false;
      }
    }

    return false;
  }

  @override
  Future<bool?> process(BuildContext context, BusinessTypeEnum? forBusiness) {
    EventTracker.unifiedReporting("check_fail_reason", {
      "business": forBusiness.toString(),
      "reason": this.eventTrackerReason,
    });
    return presentSteamGuardInvalidDialog(context);
  }
}

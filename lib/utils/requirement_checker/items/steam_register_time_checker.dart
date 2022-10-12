part of requirement_checker;

class SteamRegisterTimeChecker
    implements RequirementItemChecker<DialogPopValue?> {
  @override
  bool get isHeavy => false;

  @override
  String get eventTrackerReason => 'steam_error_register_time_unavailable';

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
  Future<DialogPopValue?> process(
      BuildContext context, BusinessTypeEnum? forBusiness) async {
    EventTracker.unifiedReporting("check_fail_reason", {
      "business": forBusiness.toString(),
      "reason": this.eventTrackerReason,
    });
    presentSteamRegisterTimeUnavailableDialog(context);
    return null;
  }
}

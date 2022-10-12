part of requirement_checker;

/// 供应功能被禁止
class OfferChecker implements RequirementItemChecker<DialogPopValue?> {
  @override
  bool get isHeavy => false;

  @override
  String get eventTrackerReason => "offer_forbidden";

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    if (response != null) {
      try {
        return response.serverCode == ServerErrorCode.offerForbidden;
      } catch (_) {
        return false;
      }
    }
    return defaultUserModel.user != null &&
        defaultUserModel.user!.lockApplyEndDate.isAfter(DateTime.now());
  }

  @override
  Future<DialogPopValue?> process(
      BuildContext context, BusinessTypeEnum? forBusiness) {
    EventTracker.unifiedReporting("check_fail_reason", {
      "business": forBusiness.toString(),
      "reason": this.eventTrackerReason,
    });
    return presentOfferForbiddenDialog(context);
  }
}

part of requirement_checker;

/// 购买能力封禁检查
class BuyChecker implements RequirementItemChecker<DialogPopValue?> {
  @override
  bool get isHeavy => false;

  @override
  String get eventTrackerReason => "buy_forbidden";

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    if (response != null) {
      try {
        return response.serverCode == ServerErrorCode.buyForbidden;
      } catch (_) {
        return false;
      }
    }
    return defaultUserModel.user != null &&
        defaultUserModel.user!.lockBuyEndDate.isAfter(DateTime.now());
  }

  @override
  Future<DialogPopValue?> process(
      BuildContext context, BusinessTypeEnum? forBusiness) {
    EventTracker.unifiedReporting("check_fail_reason", {
      "business": forBusiness.toString(),
      "reason": this.eventTrackerReason,
    });
    return presentBuyForbiddenDialog(context);
  }
}

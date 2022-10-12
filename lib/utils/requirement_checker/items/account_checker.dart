part of requirement_checker;

/// 账户封禁检查
class AccountChecker implements RequirementItemChecker<DialogPopValue?> {
  @override
  bool get isHeavy => false;

  @override
  String get eventTrackerReason => "account_closure";

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    if (response != null) {
      try {
        return response.serverCode == ServerErrorCode.accountForbidden;
      } catch (_) {
        return false;
      }
    }
    return defaultUserModel.user != null && defaultUserModel.user!.state == 2;
  }

  @override
  Future<DialogPopValue?> process(
      BuildContext context, BusinessTypeEnum? forBusiness) async {
    EventTracker.unifiedReporting("check_fail_reason", {
      "business": forBusiness.toString(),
      "reason": this.eventTrackerReason,
    });
    return presentAccountForbiddenDialog(
      context,
      // allowed: defaultUserModel.user!.lockEndDate,
    );
  }
}

part of requirement_checker;

/// 余额校验
class BalanceChecker implements RequirementItemChecker<DialogPopValue?> {
  @override
  bool get isHeavy => false;

  @override
  String get eventTrackerReason => "balance_shortage";

  BalanceChecker({this.required = 0});

  /// 需要的金额
  final double required;

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    if (response != null) {
      try {
        return response.serverCode == ServerErrorCode.balanceDeficient;
      } catch (_) {
        return false;
      }
    }

    /// 本地校验
    return defaultUserModel.login() &&
        defaultUserModel.validBalance.toDouble() < required;
  }

  @override
  Future<DialogPopValue?> process(
      BuildContext context, BusinessTypeEnum? forBusiness) {
    EventTracker.unifiedReporting("check_fail_reason", {
      "business": forBusiness.toString(),
      "reason": this.eventTrackerReason,
    });
    return presentBalanceDeficientDialog(context);
  }
}

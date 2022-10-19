part of requirement_checker;

/// 可提现余额校验
class CashBalanceChecker implements RequirementItemChecker<DialogPopValue?> {
  /// 需要的金额
  final double required;

  CashBalanceChecker({this.required = 0});

  @override
  bool get isHeavy => false;

  @override
  String get eventTrackerReason => "cash_balance_shortage";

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
    return defaultUserModel.user != null &&
        (defaultUserModel.user!.cashBalance ?? 0) < required;
  }

  @override
  Future<DialogPopValue?> process(
      BuildContext context, BusinessTypeEnum? forBusiness) {
    EventTracker.unifiedReporting("check_fail_reason", {
      "business": forBusiness.toString(),
      "reason": this.eventTrackerReason,
    });
    return presentCashBalanceDeficientDialog(context);
  }
}

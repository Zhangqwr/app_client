part of requirement_checker;

/// 当日提现订单数量校验
class WithdrawBufferChecker implements RequirementItemChecker<bool?> {
  @override
  Future<bool?> process(BuildContext context, BusinessTypeEnum? forBusiness) {
    EventTracker.unifiedReporting("check_fail_reason", {
      "business": forBusiness.toString(),
      "reason": this.eventTrackerReason,
    });
    return presentTooMuchWithdrawDialog(context);
  }

  @override
  bool get isHeavy => false;

  @override
  String get eventTrackerReason => 'withdraw_too_many';

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    if (response != null) {
      try {
        return response.serverCode == ServerErrorCode.withdrawTooMany;
      } catch (_) {
        return false;
      }
    }

    return false;
  }
}

part of requirement_checker;

/// Steam 交易状态异常
class SteamTradeAbleChecker implements RequirementItemChecker<DialogPopValue?> {
  @override
  bool get isHeavy => false;

  @override
  String get eventTrackerReason => 'steam_error_transaction_state_abnormal';

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    if (response != null) {
      return response.serverCode == ServerErrorCode.steamUntradable;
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
    return presentSteamUnTradAbleDialog(context);
  }
}

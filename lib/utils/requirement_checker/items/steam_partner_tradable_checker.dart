part of requirement_checker;

/// 对方Steam 交易状态异常
class SteamPartnerTradeAbleChecker implements RequirementItemChecker<bool?> {
  @override
  bool get isHeavy => false;

  @override
  String get eventTrackerReason =>
      'steam_error_transaction_state_abnormal_partner';

  Response<dynamic>? response;

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    if (response != null) {
      this.response = response;
      return response.serverCode == ServerErrorCode.partnerSteamUntradable;
    }
    return false;
  }

  @override
  Future<bool?> process(BuildContext context, BusinessTypeEnum? forBusiness) {
    EventTracker.unifiedReporting("check_fail_reason", {
      "business": forBusiness.toString(),
      "reason": this.eventTrackerReason,
    });
    return presentServerResponseMessageDialog(
      context,
      response,
      title: S.current.steamUnableToTrade,
    );
  }
}

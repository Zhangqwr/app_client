part of requirement_checker;

/// 检查Steam交易链接
class SteamTradeLinkChecker implements RequirementItemChecker<DialogPopValue?> {
  @override
  bool get isHeavy => false;

  @override
  String get eventTrackerReason => 'steam_error_trade_link';

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    if (response != null) {
      try {
        return response.serverCode == ServerErrorCode.invalidSteamTradeLink;
      } catch (_) {
        return false;
      }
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
    return presentSteamTradeLinkInvalidDialog(context);
  }
}

part of requirement_checker;

/// 物品不存在
class MarketNotExistChecker implements RequirementItemChecker<void> {
  @override
  bool get isHeavy => false;

  @override
  String get eventTrackerReason => "market_not_exist";

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    if (response != null) {
      try {
        return response.serverCode == ServerErrorCode.marketNotExist ||
            response.serverCode == ServerErrorCode.marketAlreadySell;
      } catch (_) {
        return false;
      }
    }
    return false;
  }

  @override
  Future<void> process(
      BuildContext context, BusinessTypeEnum? forBusiness) async {
    EventTracker.unifiedReporting("check_fail_reason", {
      "business": forBusiness.toString(),
      "reason": this.eventTrackerReason,
    });
    toastInfo(S.current.marketItemNotExist);
    return;
  }
}

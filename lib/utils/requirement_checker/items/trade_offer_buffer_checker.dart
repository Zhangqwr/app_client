part of requirement_checker;

/// 等待报价数量过多检查
class TradeOfferBufferChecker
    implements RequirementItemChecker<DialogPopValue?> {
  @override
  Future<DialogPopValue?> process(
      BuildContext context, BusinessTypeEnum? forBusiness) {
    EventTracker.unifiedReporting("check_fail_reason", {
      "business": forBusiness.toString(),
      "reason": this.eventTrackerReason,
    });
    return presentTooMuchTradeOfferDialog(context);
  }

  @override
  bool get isHeavy => false;

  @override
  String get eventTrackerReason => 'trade_offer_buffer';

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    if (response != null) {
      try {
        return response.serverCode == ServerErrorCode.tradeOfferNoBuffer;
      } catch (_) {
        return false;
      }
    }
    return false;
  }
}

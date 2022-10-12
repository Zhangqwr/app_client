part of requirement_checker;

/// 现存订单数量满了校验
class OrderBufferChecker implements RequirementItemChecker<bool?> {
  @override
  Future<bool?> process(BuildContext context, BusinessTypeEnum? forBusiness) {
    EventTracker.unifiedReporting("check_fail_reason", {
      "business": forBusiness.toString(),
      "reason": this.eventTrackerReason,
    });
    return presentTooMuchOrderDialog(context);
  }

  @override
  bool get isHeavy => false;

  @override
  String get eventTrackerReason => "order_no_buffer";

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    if (response != null) {
      try {
        return response.serverCode == ServerErrorCode.orderNoBuffer;
      } catch (_) {
        return false;
      }
    }

    return false;
  }
}

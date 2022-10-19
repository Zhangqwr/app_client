part of requirement_checker;

/// 订单不存在
class OrderNotExistChecker implements RequirementItemChecker<bool?> {
  @override
  bool get isHeavy => false;

  @override
  String get eventTrackerReason => "order_not_exist";

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    if (response != null) {
      try {
        return response.serverCode == ServerErrorCode.orderNotExist;
      } catch (_) {
        return false;
      }
    }
    return false;
  }

  @override
  Future<bool?> process(BuildContext context, BusinessTypeEnum? forBusiness) {
    EventTracker.unifiedReporting("check_fail_reason", {
      "business": forBusiness.toString(),
      "reason": this.eventTrackerReason,
    });
    return presentOrderNotExistDialog(context);
  }
}

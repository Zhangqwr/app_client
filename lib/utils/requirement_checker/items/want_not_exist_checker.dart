part of requirement_checker;

/// 求购订单不存在
class WantNotExistChecker implements RequirementItemChecker<bool?> {
  @override
  bool get isHeavy => false;

  @override
  String get eventTrackerReason => 'want_not_exist';

  @override
  Future<bool> match({Response<dynamic>? response, Object? error}) async {
    if (response != null) {
      try {
        return response.serverCode == ServerErrorCode.wantNotExist ||
            response.serverCode == ServerErrorCode.orderNotExist;
      } catch (_) {
        return false;
      }
    } else if (error != null) {
      return error.is404();
    }
    return false;
  }

  @override
  Future<bool?> process(BuildContext context, BusinessTypeEnum? forBusiness) {
    EventTracker.unifiedReporting("check_fail_reason", {
      "business": forBusiness.toString(),
      "reason": this.eventTrackerReason,
    });
    return presentWantOfferItemNotExistDialog(context);
  }
}

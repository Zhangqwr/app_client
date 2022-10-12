part of requirement_checker;

/// 求购物品是否已存在
class AccessoryWantBufferChecker
    implements RequirementItemChecker<DialogPopValue?> {
  @override
  bool get isHeavy => false;

  @override
  String get eventTrackerReason => "want_only_one";

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    if (response != null) {
      try {
        return response.serverCode == ServerErrorCode.wantbuyItemExistence;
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
    return presentAccessoryTooMuchWantDialog(context);
  }
}

part of requirement_checker;

/// 店铺是否封禁检查。
class ShopChecker implements RequirementItemChecker<bool?> {
  @override
  bool get isHeavy => true;

  @override
  String get eventTrackerReason => "shop_forbidden";

  @override
  Future<bool?> process(BuildContext context, BusinessTypeEnum? forBusiness) {
    EventTracker.unifiedReporting("check_fail_reason", {
      "business": forBusiness.toString(),
      "reason": this.eventTrackerReason,
    });
    return presentShopForbiddenDialog(context);
  }

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    try {
      if (response != null) {
        return response.serverCode == ServerErrorCode.shopForbidden;
      }

      final resp = await BaseNetWork.instance.openapi.getMeApi().mySeller();
      return resp.data!.data!.state == 1;
    } catch (_) {
      return false;
    }
  }
}

part of requirement_checker;

/// 店铺在售数量过多检查。
class ShopSellingBufferChecker implements RequirementItemChecker<bool?> {
  @override
  bool get isHeavy => true;

  @override
  String get eventTrackerReason => "shop_selling_exceed";

  int? selling;

  @override
  Future<bool?> process(
      BuildContext context, BusinessTypeEnum? forBusiness) async {
    EventTracker.unifiedReporting("check_fail_reason", {
      "business": forBusiness.toString(),
      "reason": this.eventTrackerReason,
    });
    toastInfo(
        '${S.current.sellCountLimited}（${ConfigStore.instance.maxOnSell} ${S.current.piece}）${S.current.currentSelling} ${selling ?? 0} ${S.current.piece}');
    return null;
  }

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    try {
      if (response != null) {
        return response.serverCode == ServerErrorCode.shopForbidden;
      }

      final resp = await BaseNetWork.instance.openapi
          .getMarketNodeApi()
          .myMarket(
              appId: defaultGameSelectStore.currentGame.id, size: 1, page: 1);
      selling = resp.data!.total;
      return resp.data!.total >= ConfigStore.instance.maxOnSell;
      // return resp.data!.total >= 1;
    } catch (_) {
      return false;
    }
  }
}

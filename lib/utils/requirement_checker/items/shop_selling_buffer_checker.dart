part of requirement_checker;

/// 店铺是否封禁检查。
class ShopSellingBufferChecker implements RequirementItemChecker<bool?> {
  @override
  bool get isHeavy => true;

  int? selling;

  @override
  Future<bool?> process(BuildContext context) async {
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
          .getMarketApi()
          .myMarket(size: 1, page: 1);
      selling = resp.data!.total;
      return resp.data!.total >= ConfigStore.instance.maxOnSell;
      // return resp.data!.total >= 1;
    } catch (_) {
      return false;
    }
  }
}

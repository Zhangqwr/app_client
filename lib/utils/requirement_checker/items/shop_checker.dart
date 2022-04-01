part of requirement_checker;

/// 店铺是否封禁检查。
class ShopChecker implements RequirementItemChecker<bool?> {
  @override
  bool canProcess({required RequirementItem item}) {
    return item == RequirementItem.shop;
  }

  @override
  bool get isHeavy => true;

  @override
  Future<bool?> process(BuildContext context) {
    return presentShopForbiddenDialog(context);
  }

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    try {
      if (response != null) {
        return response.serverCode == ServerErrorCode.shopForbidden;
      }

      final resp = await BaseNetWork.instance.openapi.getMeApi().mySeller();
      return resp.isSuccess && resp.data!.data!.state == 1;
    } catch (_) {
      return false;
    }
  }
}

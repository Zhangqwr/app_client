part of requirement_checker;

/// 店铺是否离线校验。
/// TODO: ShopChecker 也会使用接口校验。两者同时使用可以共享请求结果。
class ShopOfflineChecker implements RequirementItemChecker<DialogPopValue?> {
  @override
  bool canProcess({required RequirementItem item}) {
    return item == RequirementItem.shop;
  }

  @override
  bool get isHeavy => true;

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    try {
      if (response != null) {
        /// 后台不会返回因店铺离线的错误
        return false;
      }

      final resp = await BaseNetWork.instance.openapi.getMeApi().mySeller();
      return resp.isSuccess && resp.data!.data!.state == 2;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<DialogPopValue?> process(BuildContext context) {
    return presentShopOfflineDialog(context);
  }
}

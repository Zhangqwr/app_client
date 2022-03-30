part of requirement_checker;

class ShopProcessor implements RequirementItemProcessor<bool?> {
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

      final resp = await getOpenapi().getMeApi().mySeller();
      return resp.isSuccess && resp.data!.data!.state == 1;
    } catch (_) {
      return false;
    }
  }
}

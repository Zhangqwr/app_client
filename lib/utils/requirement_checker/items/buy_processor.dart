part of requirement_checker;

/// 购买能力封禁检查
class BuyProcessor implements RequirementItemProcessor<DialogPopValue?> {
  @override
  bool canProcess({required RequirementItem item}) {
    return item == RequirementItem.buy;
  }

  @override
  bool get isHeavy => false;

  @override
  Future<bool> validate({Response<dynamic>? response}) async {
    if (response != null) {
      try {
        return response.serverCode != ServerErrorCode.buyForbidden;
      } catch (_) {
        return true;
      }
    }
    return defaultUserModel.user != null &&
        defaultUserModel.user!.lockBuyEndDate.isBefore(DateTime.now());
  }

  @override
  Future<DialogPopValue?> process(BuildContext context) async {
    final ret = await presentBuyForbiddenDialog(context);
    return ret;
  }
}

part of requirement_checker;

/// 账户封禁检查
class AccountProcessor implements RequirementItemProcessor<bool?> {
  @override
  bool canProcess({required RequirementItem item}) {
    return item == RequirementItem.account;
  }

  @override
  bool get isHeavy => false;

  @override
  Future<bool> validate({Response<dynamic>? response}) async {
    if (response != null) {
      try {
        return response.statusCode != ServerErrorCode.accountForbidden;
      } catch (_) {
        return true;
      }
    }
    return defaultUserModel.user != null && defaultUserModel.user!.state == 1;
  }

  @override
  Future<bool?> process(BuildContext context) async {
    return presentAccountForbiddenDialog(
      context,
      allowed: defaultUserModel.user!.lockEndDate,
    );
  }
}

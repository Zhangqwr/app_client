part of requirement_checker;

/// 余额校验
class BalanceChecker implements RequirementItemChecker<DialogPopValue?> {
  /// 需要的金额
  final double required;

  BalanceChecker({this.required = 0});

  @override
  bool canProcess({required RequirementItem item}) {
    return item == RequirementItem.balance;
  }

  @override
  bool get isHeavy => false;

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    if (response != null) {
      try {
        return response.serverCode == ServerErrorCode.balanceDeficient;
      } catch (_) {
        return false;
      }
    }

    /// 本地校验
    return defaultUserModel.user != null &&
        (defaultUserModel.user!.balance ?? 0) < required;
  }

  @override
  Future<DialogPopValue?> process(BuildContext context) {
    return presentBalanceDeficientDialog(context);
  }
}

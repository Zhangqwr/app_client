part of requirement_checker;

/// 登陆状态处理器。
/// 登陆成功后会携带用户信息
class LoginChecker implements RequirementItemChecker<Account?> {
  @override
  bool get isHeavy => false;

  @override
  String get eventTrackerReason => "no_login";

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    if (response != null) {
      return response.statusCode != 401;
    }
    return !UserModel.isLogin();
  }

  @override
  Future<Account?> process(
      BuildContext context, BusinessTypeEnum? forBusiness) async {
    EventTracker.unifiedReporting("check_fail_reason", {
      "business": forBusiness.toString(),
      "reason": this.eventTrackerReason,
    });
    final route = LoginRoute();
    return context.router.push(route);
  }
}

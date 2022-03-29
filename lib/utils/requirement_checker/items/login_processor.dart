part of requirement_checker;

/// 登陆状态处理器。
/// 登陆成功后会携带用户信息
class LoginProcessor implements RequirementItemProcessor<Account?> {
  @override
  bool canProcess({required RequirementItem item}) {
    return item == RequirementItem.login;
  }

  @override
  bool get isHeavy => false;

  @override
  Future<bool> validate({Response<dynamic>? response}) async {
    if (response != null) {
      return response.statusCode != 401;
    }
    return UserModel.isLogin();
  }

  @override
  Future<Account?> process(BuildContext context) async {
    final route = LoginRoute(onResult: ({Account? user}) {
      if (user != null) {
        context.router.pop(user);
      }
    });

    return context.router.push(route);
  }
}

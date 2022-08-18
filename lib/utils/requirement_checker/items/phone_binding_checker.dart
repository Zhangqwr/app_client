part of requirement_checker;

/// 是否绑定手机号检查
class PhoneBindingChecker implements RequirementItemChecker<bool?> {
  @override
  bool get isHeavy => false;

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    /// 暂不知服务器状态码
    if (response != null) {
      return false;
    }
    return defaultUserModel.user?.phoneNumber == null;
  }

  @override
  Future<bool?> process(BuildContext context) async {
    NavigatorUtils.push(context, BindPhoneInputNumberPageRoute());
    return true;
  }
}

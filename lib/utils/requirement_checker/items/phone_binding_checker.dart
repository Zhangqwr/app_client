part of requirement_checker;

/// 是否绑定手机号检查
class PhoneBindingChecker implements RequirementItemChecker<bool?> {
  @override
  bool get isHeavy => false;

  @override
  String get eventTrackerReason => "phone_not_binding";

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    /// 暂不知服务器状态码
    if (response != null) {
      return false;
    }

    return SpUtil.getBool(UserPreferencesKey.skipBindingPhone) == false &&
        defaultUserModel.user?.phoneNumber == null;
  }

  @override
  Future<bool?> process(
      BuildContext context, BusinessTypeEnum? forBusiness) async {
    EventTracker.unifiedReporting("check_fail_reason", {
      "business": forBusiness.toString(),
      "reason": this.eventTrackerReason,
    });
    final ret = await NavigatorUtils.push(
        context, BindPhoneInputNumberPageRoute(enableSkip: true));
    return ret == true;
  }
}

part of requirement_checker;

/// 可提现余额校验
class JustPromptChecker implements RequirementItemChecker<bool?> {
  @override
  String get eventTrackerReason => "just_prompt_checker";

  @override
  bool get isHeavy => false;

  Response<dynamic>? response;

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    this.response = response;
    return response != null;
  }

  @override
  Future<bool?> process(BuildContext context, BusinessTypeEnum? forBusiness) {
    return presentServerResponseMessageDialog(context, response);
  }
}

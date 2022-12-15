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
    try {
      if (response == null) {
        return false;
      }
      this.response = response;
      return response.serverCode != 0;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<bool?> process(BuildContext context, BusinessTypeEnum? forBusiness) {
    return presentServerResponseMessageDialog(context, response);
  }
}

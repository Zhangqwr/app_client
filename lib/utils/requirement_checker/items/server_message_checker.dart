part of requirement_checker;

/// 服务器无法处理的检查。
class ServerMessageChecker implements RequirementItemChecker<bool?> {
  @override
  bool get isHeavy => false;

  @override
  String get eventTrackerReason => "server_can_not_handle";

  Response<dynamic>? response;

  @override
  Future<bool?> process(BuildContext context, BusinessTypeEnum? forBusiness) {
    EventTracker.unifiedReporting("check_fail_reason", {
      "business": forBusiness.toString(),
      "reason": this.eventTrackerReason,
    });
    return presentServerResponseMessageDialog(context, response);
  }

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    try {
      this.response = response;
      return response?.serverCode == ServerErrorCode.cannotHandle ||
          response?.serverCode == ServerErrorCode.serverError;
    } catch (_) {
      return false;
    }
  }
}

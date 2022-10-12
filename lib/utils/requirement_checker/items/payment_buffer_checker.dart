part of requirement_checker;

/// 等待支付数量校验
class PaymentBufferChecker implements RequirementItemChecker<DialogPopValue?> {
  @override
  Future<DialogPopValue?> process(
      BuildContext context, BusinessTypeEnum? forBusiness) {
    EventTracker.unifiedReporting("check_fail_reason", {
      "business": forBusiness.toString(),
      "reason": this.eventTrackerReason,
    });
    return presentTooMuchWaitingPayDialog(context);
  }

  @override
  bool get isHeavy => false;

  @override
  String get eventTrackerReason => "waiting_pay_buffer";

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    if (response != null) {
      try {
        return response.serverCode == ServerErrorCode.paymentNoBuffer;
      } catch (_) {
        return false;
      }
    }
    return false;
  }
}

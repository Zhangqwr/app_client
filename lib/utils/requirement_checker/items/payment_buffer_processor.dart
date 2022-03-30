part of requirement_checker;

/// 等待支付数量校验
class PaymentBufferProcessor
    implements RequirementItemProcessor<DialogPopValue?> {
  @override
  bool canProcess({required RequirementItem item}) {
    return item == RequirementItem.waitingPayBuffer;
  }

  @override
  Future<DialogPopValue?> process(BuildContext context) {
    return presentTooMuchWaitingPayDialog(context);
  }

  @override
  bool get isHeavy => false;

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

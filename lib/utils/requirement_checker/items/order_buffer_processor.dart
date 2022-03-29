part of requirement_checker;

/// 现存订单数量校验
class OrderBufferProcessor implements RequirementItemProcessor<bool?> {
  @override
  bool canProcess({required RequirementItem item}) {
    return item == RequirementItem.orderCountBuffer;
  }

  @override
  Future<bool?> process(BuildContext context) {
    return presentTooMuchOrderDialog(context);
  }

  @override
  bool get isHeavy => false;

  @override
  Future<bool> validate({Response<dynamic>? response}) async {
    if (response != null) {
      try {
        return response.serverCode != ServerErrorCode.orderNoBuffer;
      } catch (_) {
        return true;
      }
    }

    return true;
  }
}

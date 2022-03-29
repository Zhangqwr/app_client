part of requirement_checker;

/// 报价数量检查
class TradeOfferBufferProcessor
    implements RequirementItemProcessor<DialogPopValue?> {
  @override
  bool canProcess({required RequirementItem item}) {
    return item == RequirementItem.tradeOfferBuffer;
  }

  @override
  Future<DialogPopValue?> process(BuildContext context) {
    return presentTooMuchTradeOfferDialog(context);
  }

  @override
  bool get isHeavy => false;

  @override
  Future<bool> validate({Response<dynamic>? response}) async {
    if (response != null) {
      try {
        return response.serverCode != ServerErrorCode.tradeOfferNoBuffer;
      } catch (_) {
        return true;
      }
    }
    return true;
  }
}

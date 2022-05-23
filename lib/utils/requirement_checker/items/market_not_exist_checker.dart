part of requirement_checker;

class MarketNotExistChecker implements RequirementItemChecker<void> {
  @override
  bool get isHeavy => false;

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    if (response != null) {
      try {
        return response.serverCode == ServerErrorCode.marketNotExist ||
            response.serverCode == ServerErrorCode.marketAlreadySell;
      } catch (_) {
        return false;
      }
    }
    return false;
  }

  @override
  Future<void> process(BuildContext context) async {
    toastInfo('饰品异常，请重试');
    eventBusUtil.emit(MarketNotExistEvent());
    return;
  }
}

part of requirement_checker;

/// 求购订单不存在
class WantNotExistChecker implements RequirementItemChecker<bool?> {
  @override
  bool get isHeavy => false;

  @override
  String get eventTrackerReason => 'want_not_exist';

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    if (response != null) {
      try {
        return response.serverCode == ServerErrorCode.wantNotExist ||
            response.serverCode == ServerErrorCode.orderNotExist;
      } catch (_) {
        return false;
      }
    }
    return false;
  }

  @override
  Future<bool?> process(BuildContext context) {
    return presentWantOfferItemNotExistDialog(context);
  }
}

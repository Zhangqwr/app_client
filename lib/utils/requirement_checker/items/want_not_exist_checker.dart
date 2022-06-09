part of requirement_checker;

class WantNotExistChecker implements RequirementItemChecker<bool?> {
  @override
  bool get isHeavy => false;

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

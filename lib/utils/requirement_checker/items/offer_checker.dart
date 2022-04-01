part of requirement_checker;

class OfferChecker implements RequirementItemChecker<DialogPopValue?> {
  @override
  bool canProcess({required RequirementItem item}) {
    return item == RequirementItem.offer;
  }

  @override
  bool get isHeavy => false;

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    if (response != null) {
      try {
        return response.serverCode == ServerErrorCode.offerForbidden;
      } catch (_) {
        return false;
      }
    }
    return defaultUserModel.user != null &&
        defaultUserModel.user!.lockApplyEndDate.isAfter(DateTime.now());
  }

  @override
  Future<DialogPopValue?> process(BuildContext context) {
    return presentOfferForbiddenDialog(context);
  }
}

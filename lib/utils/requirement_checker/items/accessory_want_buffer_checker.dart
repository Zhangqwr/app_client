part of requirement_checker;

/// 求购只能有一个
class AccessoryWantBufferChecker
    implements RequirementItemChecker<DialogPopValue?> {
  @override
  bool get isHeavy => false;

  @override
  String get eventTrackerReason => "want_only_one";

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    if (response != null) {
      try {
        return response.serverCode == ServerErrorCode.accountForbidden;
      } catch (_) {
        return false;
      }
    }
    return false;
  }

  @override
  Future<DialogPopValue?> process(BuildContext context) {
    return presentAccessoryTooMuchWantDialog(context);
  }
}

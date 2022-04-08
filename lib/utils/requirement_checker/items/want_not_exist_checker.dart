part of requirement_checker;

class WantNotExistChecker implements RequirementItemChecker<bool?> {
  @override
  bool get isHeavy => false;

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    if (response != null) {
      try {
        response.serverCode == ServerErrorCode.wantNotExist;
      } catch (_) {
        return false;
      }
    }
    return false;
  }

  @override
  Future<bool?> process(BuildContext context) async {
    toastInfo('信息异常，请重试');
    eventBusUtil.emit(WantNotExistEvent());
    return false;
  }
}

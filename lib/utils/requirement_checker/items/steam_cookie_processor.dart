part of requirement_checker;

/// steam cookie 检查
class SteamCookieProcessor
    implements RequirementItemProcessor<DialogPopValue?> {
  @override
  bool canProcess({required RequirementItem item}) {
    return item == RequirementItem.steamCookie;
  }

  @override
  bool get isHeavy => false;

  @override
  Future<bool> validate({Response<dynamic>? response}) async {
    if (response != null) {
      try {
        return response.serverCode != ServerErrorCode.invalidSteamCookie;
      } catch (_) {
        return true;
      }
    }

    /// 本地校验无法获取steam cookie状态，直接通过
    return true;
  }

  @override
  Future<DialogPopValue?> process(BuildContext context) {
    return presentSteamCookieInvalidDialog(context);
  }
}

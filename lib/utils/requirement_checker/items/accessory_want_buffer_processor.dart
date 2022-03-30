part of requirement_checker;

class AccessoryWantBufferProcessor
    implements RequirementItemProcessor<DialogPopValue?> {
  @override
  bool canProcess({required RequirementItem item}) {
    return item == RequirementItem.accessoryWantBuffer;
  }

  @override
  bool get isHeavy => false;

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

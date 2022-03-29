part of requirement_checker;

class InventoryBufferProcessor implements RequirementItemProcessor<bool?> {
  @override
  Future<bool?> process(BuildContext context) {
    // TODO: implement handle
    throw UnimplementedError();
  }

  @override
  bool canProcess({required RequirementItem item}) {
    return item == RequirementItem.inventoryBuffer;
  }

  @override
  bool get isHeavy => false;

  @override
  Future<bool> validate({Response<dynamic>? response}) async {
    if (response != null) {
      try {
        return response.serverCode != ServerErrorCode.inventoryNoBuffer;
      } catch (_) {
        return true;
      }
    }

    /// 本地校验直接通过
    return true;
  }
}

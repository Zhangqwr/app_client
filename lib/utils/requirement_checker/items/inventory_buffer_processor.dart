part of requirement_checker;

class InventoryBufferProcessor implements RequirementItemProcessor<bool?> {
  @override
  Future<bool?> process(BuildContext context) {
    return presentInventoryFullDialog(context);
  }

  @override
  bool canProcess({required RequirementItem item}) {
    return item == RequirementItem.inventoryBuffer;
  }

  @override
  bool get isHeavy => false;

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    if (response != null) {
      try {
        return response.serverCode != ServerErrorCode.inventoryNoBuffer;
      } catch (_) {
        return false;
      }
    }

    return false;
  }
}

part of requirement_checker;

/// 库存空间不足检查
class InventoryBufferChecker implements RequirementItemChecker<bool?> {
  @override
  Future<bool?> process(BuildContext context, BusinessTypeEnum? forBusiness) {
    EventTracker.unifiedReporting("check_fail_reason", {
      "business": forBusiness.toString(),
      "reason": this.eventTrackerReason,
    });
    return presentInventoryFullDialog(context);
  }

  @override
  bool get isHeavy => false;

  @override
  String get eventTrackerReason => "inventory_buffer_shortage";

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    if (response != null) {
      try {
        return response.serverCode == ServerErrorCode.inventoryNoBuffer;
      } catch (_) {
        return false;
      }
    }

    return false;
  }
}

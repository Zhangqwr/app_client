part of requirement_checker;

/// 服务器无法处理的检查。
class SellStickerChecker implements RequirementItemChecker<bool?> {
  @override
  String get eventTrackerReason => "sell_sticker_confirm";

  @override
  bool get isHeavy => false;

  @override
  Future<bool> match({Response<dynamic>? response}) async {
    Log.d(
        "SellStickerChecker ${SpUtil.getBool(UserPreferencesKey.skipConfirmSticker)}");
    return SpUtil.getBool(UserPreferencesKey.skipConfirmSticker) == false;
  }

  @override
  Future<bool?> process(
      BuildContext context, BusinessTypeEnum? forBusiness) async {
    return presentStickerConfirmDialog(context);
  }
}

part of requirement_checker;

/// 本地steam信息校验
class RequirementLocalChecker extends RequirementChecker {
  @override
  Future<List<RequirementItem>> validate() async {
    final user = defaultUserModel.user;
    final ret = <RequirementItem>[];
    for (final item in items) {
      switch (item) {
        case RequirementItem.account:
          if (user == null || user.state == 2) {
            ret.add(item);
          }
          break;
        case RequirementItem.shop:
          try {
            final resp = await getOpenapi().getMeApi().mySeller();

            /// 请求没成功，或获取到的状态不为0
            if (!resp.isSuccess ||
                resp.data!.code != 0 ||
                resp.data!.data!.state != 0) {
              ret.add(item);
            }
          } catch (_) {
            /// 出错默认代表校验通过
          }
          break;
        case RequirementItem.steamApiKey:
          if (user == null || user.steamApiKey == null) {
            ret.add(item);
          }
          break;
        case RequirementItem.steamTradeLink:
          if (user == null || user.steamTradeUrl == null) {
            ret.add(item);
          }
          break;
        case RequirementItem.steamInventory:
          if (user == null || user.steamInventoryVisibility != 3) {
            ret.add(item);
          }
          break;
        case RequirementItem.login:
          if (user == null) {
            ret.add(item);
          }
          break;
        case RequirementItem.steamCookie:
          // TODO: Handle this case.
          break;
      }
    }
    return ret;
  }

  RequirementLocalChecker(
    BuildContext context, {
    List<RequirementItem>? items,
    bool? enableDialog,
    RequirementCheckerInspector? beforeDialog,
    RequirementCheckerInspector? afterDialog,
  }) : super(
          context,
          items: items ?? RequirementItem.values,
          enableDialog: enableDialog ?? true,
          beforeDialog: beforeDialog,
          afterDialog: afterDialog,
        );

  /// 快速生成校验steam相关信息（apikey, trade url, 库存公开）的checker
  RequirementLocalChecker.steam(
    BuildContext context, {
    bool? enableDialog,
    RequirementCheckerInspector? beforeDialog,
    RequirementCheckerInspector? afterDialog,
  }) : super(
          context,
          items: const [
            RequirementItem.steamApiKey,
            RequirementItem.steamTradeLink,
            // RequirementItem.steamInventory,
          ],
          enableDialog: enableDialog ?? true,
          beforeDialog: beforeDialog,
          afterDialog: afterDialog,
        );

  /// 快速生成校验checker。白名单模式，只校验指定条目。
  RequirementLocalChecker.only(
    BuildContext context, {
    required List<RequirementItem> items,
    bool? enableDialog,
    RequirementCheckerInspector? beforeDialog,
    RequirementCheckerInspector? afterDialog,
  }) : super(
          context,
          items: items,
          enableDialog: enableDialog ?? true,
          beforeDialog: beforeDialog,
          afterDialog: afterDialog,
        );

  /// 快速生成校验checker。黑名单模式，指定的不会校验，其他全部校验。
  RequirementLocalChecker.exclude(
    BuildContext context, {
    required List<RequirementItem> items,
    bool? enableDialog,
    RequirementCheckerInspector? beforeDialog,
    RequirementCheckerInspector? afterDialog,
  }) : super(
          context,
          items: RequirementItem.values
              .where((element) => !items.contains(element))
              .toList(growable: false),
          enableDialog: enableDialog ?? true,
          beforeDialog: beforeDialog,
          afterDialog: afterDialog,
        );
}

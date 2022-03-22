part of requirement_checker;

/// 本地信息校验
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
            if (resp.isSuccess &&
                resp.data!.code == 0 &&
                resp.data!.data!.state == 1) {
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
        case RequirementItem.steamInventoryPublic:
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

          /// 该校验交给服务器
          break;
        case RequirementItem.buy:
          // TODO: Handle this case.
          break;
        case RequirementItem.inventoryBuffer:
          // TODO: Handle this case.
          break;
        case RequirementItem.orderCountBuffer:
          // TODO: Handle this case.
          break;
        case RequirementItem.tradeOfferBuffer:
          // TODO: Handle this case.
          break;
        case RequirementItem.waitingPayBuffer:
          // TODO: Handle this case.
          break;
        case RequirementItem.steamTrade:
          // TODO: Handle this case.
          break;
        case RequirementItem.accessoryWantBuffer:
          // TODO: Handle this case.
          break;
        case RequirementItem.offer:
          // TODO: Handle this case.
          break;
      }
    }
    return ret;
  }

  RequirementLocalChecker(
    BuildContext context, {
    List<RequirementItem>? items,
    bool? enableLoadingWhenNetworkingCheck,
    bool? enableDefaultProcessing,
    RequirementCheckerInspector? beforeProcessing,
    RequirementCheckerInspector? afterProcessing,
  }) : super(
          context,
          items: items ?? RequirementItem.values,
          enableLoadingWhenNetworkingCheck:
              enableLoadingWhenNetworkingCheck ?? true,
          enableDefaultProcessing: enableDefaultProcessing ?? true,
          beforeProcessing: beforeProcessing,
          afterProcessing: afterProcessing,
        );

  /// 快速生成校验steam相关信息（apikey, trade url, 库存公开）的checker
  RequirementLocalChecker.steam(
    BuildContext context, {
    bool? enableDefaultProcessing,
    RequirementCheckerInspector? beforeProcessing,
    RequirementCheckerInspector? afterProcessing,
  }) : super(
          context,
          items: const [
            RequirementItem.steamApiKey,
            RequirementItem.steamTradeLink,
            // RequirementItem.steamInventory,
          ],
          enableDefaultProcessing: enableDefaultProcessing ?? true,
          beforeProcessing: beforeProcessing,
          afterProcessing: afterProcessing,
        );

  /// 快速生成校验checker。白名单模式，只校验指定条目。
  RequirementLocalChecker.only(
    BuildContext context, {
    required List<RequirementItem> items,
    bool? enableLoadingWhenNetworkingCheck,
    bool? enableDefaultProcessing,
    RequirementCheckerInspector? beforeProcessing,
    RequirementCheckerInspector? afterProcessing,
  }) : super(
          context,
          enableLoadingWhenNetworkingCheck:
              enableLoadingWhenNetworkingCheck ?? true,
          items: items,
          enableDefaultProcessing: enableDefaultProcessing ?? true,
          beforeProcessing: beforeProcessing,
          afterProcessing: afterProcessing,
        );

  /// 快速生成校验checker。黑名单模式，指定的不会校验，其他全部校验。
  RequirementLocalChecker.exclude(
    BuildContext context, {
    required List<RequirementItem> items,
    bool? enableLoadingWhenNetworkingCheck,
    bool? enableDefaultProcessing,
    RequirementCheckerInspector? beforeProcessing,
    RequirementCheckerInspector? afterProcessing,
  }) : super(
          context,
          enableLoadingWhenNetworkingCheck:
              enableLoadingWhenNetworkingCheck ?? true,
          items: RequirementItem.values
              .where((element) => !items.contains(element))
              .toList(growable: false),
          enableDefaultProcessing: enableDefaultProcessing ?? true,
          beforeProcessing: beforeProcessing,
          afterProcessing: afterProcessing,
        );
}

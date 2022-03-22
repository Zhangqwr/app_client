part of requirement_checker;

/// 网络请求的校验
class RequirementResponseChecker extends RequirementChecker {
  final Response<dynamic> response;

  @override
  Future<List<RequirementItem>> validate() async {
    /// 接口未成功，直接判定为成功
    if (!response.isSuccess || response.data == null) {
      return [];
    }
    try {
      final code = response.data.code;
      final ret = <RequirementItem>[];
      for (final item in items) {
        switch (item) {

          /// 接口不支持的直接跳过
          case RequirementItem.login:
          case RequirementItem.account:
          case RequirementItem.shop:
            break;
          case RequirementItem.steamApiKey:
            if (code == ServerErrorCode.invalidSteamApiKey) {
              ret.add(item);
            }
            break;
          case RequirementItem.steamTradeLink:
            if (code == ServerErrorCode.invalidSteamTradeLink) {
              ret.add(item);
            }
            break;
          case RequirementItem.steamInventoryPublic:
            break;
          case RequirementItem.steamCookie:
            if (code == ServerErrorCode.invalidSteamCookie) {
              ret.add(item);
            }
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
    } catch (_) {
      return [];
    }
  }

  RequirementResponseChecker(BuildContext context,
      {required this.response,
      List<RequirementItem>? items,
      bool? enableLoadingWhenNetworkingCheck,
      bool? enableDefaultProcessing,
      RequirementCheckerInspector? beforeProcessing,
      RequirementCheckerInspector? afterProcessing})
      : super(
          context,
          enableLoadingWhenNetworkingCheck:
              enableLoadingWhenNetworkingCheck ?? true,
          items: items ?? RequirementItem.values,
          enableDefaultProcessing: enableDefaultProcessing ?? true,
          beforeProcessing: beforeProcessing,
          afterProcessing: afterProcessing,
        );

  RequirementResponseChecker.steam(BuildContext context,
      {required this.response,
      bool? enableDefaultProcessing,
      RequirementCheckerInspector? beforeProcessing,
      RequirementCheckerInspector? afterProcessing})
      : super(
          context,
          items: const [
            RequirementItem.steamApiKey,
            RequirementItem.steamTradeLink,
            RequirementItem.steamInventoryPublic,
            RequirementItem.steamCookie,
          ],
          enableDefaultProcessing: enableDefaultProcessing ?? true,
          beforeProcessing: beforeProcessing,
          afterProcessing: afterProcessing,
        );

  /// 快速生成校验checker。白名单模式，只校验指定条目。
  RequirementResponseChecker.only(
    BuildContext context, {
    required this.response,
    required List<RequirementItem> items,
    bool? enableLoadingWhenNetworkingCheck,
    bool? enableDefaultProcessing,
    RequirementCheckerInspector? beforeProcessing,
    RequirementCheckerInspector? afterProcessing,
  }) : super(
          context,
          items: items,
          enableLoadingWhenNetworkingCheck:
              enableLoadingWhenNetworkingCheck ?? true,
          enableDefaultProcessing: enableDefaultProcessing ?? true,
          beforeProcessing: beforeProcessing,
          afterProcessing: afterProcessing,
        );

  /// 快速生成校验checker。黑名单模式，指定的不会校验，其他全部校验。
  RequirementResponseChecker.exclude(
    BuildContext context, {
    required this.response,
    required List<RequirementItem> items,
    bool? enableLoadingWhenNetworkingCheck,
    bool? enableDefaultProcessing,
    RequirementCheckerInspector? beforeProcessing,
    RequirementCheckerInspector? afterProcessing,
  }) : super(
          context,
          items: RequirementItem.values
              .where((element) => !items.contains(element))
              .toList(growable: false),
          enableLoadingWhenNetworkingCheck:
              enableLoadingWhenNetworkingCheck ?? true,
          enableDefaultProcessing: enableDefaultProcessing ?? true,
          beforeProcessing: beforeProcessing,
          afterProcessing: afterProcessing,
        );
}

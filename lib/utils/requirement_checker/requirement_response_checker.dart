part of requirement_checker;

/// 网络请求的steam校验
class RequirementResponseChecker extends RequirementChecker {
  final Response<dynamic> response;

  @override
  List<RequirementItem> validate() {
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
          case RequirementItem.steamInventory:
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
      bool? enableDialog,
      RequirementCheckerInspector? beforeDialog,
      RequirementCheckerInspector? afterDialog})
      : super(
          context,
          items: items ?? RequirementItem.values,
          enableDialog: enableDialog ?? true,
          beforeDialog: beforeDialog,
          afterDialog: afterDialog,
        );

  RequirementResponseChecker.steam(BuildContext context,
      {required this.response,
      bool? enableDialog,
      RequirementCheckerInspector? beforeDialog,
      RequirementCheckerInspector? afterDialog})
      : super(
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
}

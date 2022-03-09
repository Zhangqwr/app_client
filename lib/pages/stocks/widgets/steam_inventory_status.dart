import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:flutter/material.dart';

/// 具体的状态
enum SteamInventoryStatusType {
  /// 不可用状态
  unavailable,

  /// 上架售卖中
  selling,

  /// 供应求购中
  offering
}

/// steam物品状态 - 上架中/供应中
class SteamInventoryStatus extends StatelessWidget {
  const SteamInventoryStatus({Key? key, required this.type}) : super(key: key);
  final SteamInventoryStatusType type;
  @override
  Widget build(BuildContext context) {
    switch (type) {
      case SteamInventoryStatusType.unavailable:
        return IconFont(
          IconNames.icon_shanchujinzhi,
          size: 12,
        );
      case SteamInventoryStatusType.selling:
        return IconFont(
          IconNames.icon_shangjiashangpin_02,
          size: 12,
        );
      case SteamInventoryStatusType.offering:
        return IconFont(
          IconNames.icon_shangjiashangpin_02,
          size: 12,
        );
    }
  }
}

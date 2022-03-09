import 'package:cs2go_app/constants/colors.dart';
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
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: _getTypeColor(),
        borderRadius: BorderRadius.circular(2),
      ),
      child: Text(
        _getTypeText(),
        style: const TextStyle(fontSize: 7, color: Colors.white),
      ),
    );
  }

  String _getTypeText() {
    switch (type) {
      case SteamInventoryStatusType.unavailable:
        return "不可用";
      case SteamInventoryStatusType.selling:
        return '上架中';
      case SteamInventoryStatusType.offering:
        return '供应中';
    }
  }

  Color _getTypeColor() {
    switch (type) {
      case SteamInventoryStatusType.unavailable:
        return AppColors.disabledBtnText;
      case SteamInventoryStatusType.selling:
        return AppColors.primaryYellow;
      case SteamInventoryStatusType.offering:
        return AppColors.fromHex('#50CAA4');
    }
  }
}

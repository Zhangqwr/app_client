import 'package:cs2go_app/pages/order/order_status_action_enum.dart';

/// 一个订单状态对应的提示和必要的操作
class OrderStatusTips {
  /// 提示文字
  final String? hintLabel;

  /// 操作文字
  final String? actionLabel;

  /// 操作动作枚举
  final OrderStatusActionType? action;

  bool get hasAction => action != null;

  OrderStatusTips({
    this.hintLabel,
    this.actionLabel,
    this.action,
  });
}

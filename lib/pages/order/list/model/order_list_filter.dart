import 'package:flutter/material.dart';

/// 只表示订单列表的筛选项。对应的具体订单状态可能有多个
abstract class OrderListFilter {
  /// 对接服务器接口
  int? get toServerStatus;

  /// 显示文字
  String getName(BuildContext context);
}

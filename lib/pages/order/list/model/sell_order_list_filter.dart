import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/order/order_status_enum.dart';
import 'package:flutter/material.dart';

import 'order_list_filter.dart';

/// null/不传:全部,1待支付,等待,2待发货，待打款,3待收货,4已完成,5发货失败，打款失败,6超时取消
class SellOrderFilterAll implements OrderListFilter {
  @override
  int? get toServerStatus => null;

  @override
  String getName(BuildContext context) {
    return S.of(context).all;
  }
}

/// 售卖订单 - 等待发货
class SellOrderFilterWaitingDeliver implements OrderListFilter {
  @override
  int? get toServerStatus => OrderStatusEnum.waitSend.statusCode;

  @override
  String getName(BuildContext context) {
    return S.of(context).waitSend;
  }
}

import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/order/order_status_enum.dart';
import 'package:flutter/src/widgets/framework.dart';

import 'order_list_filter.dart';

class BuyOrderFilterAll implements OrderListFilter {
  @override
  int? get toServerStatus => null;

  @override
  String getName(BuildContext context) {
    return S.of(context).all;
  }
}

class BuyOrderFilterWaitingPay implements OrderListFilter {
  @override
  int? get toServerStatus => OrderStatusEnum.waitPay.statusCode;

  @override
  String getName(BuildContext context) {
    return S.of(context).waitPay;
  }
}

class BuyOrderFilterWaitingSendOffer implements OrderListFilter {
  @override
  int? get toServerStatus => OrderStatusEnum.waitSend.statusCode;

  @override
  String getName(BuildContext context) {
    return S.of(context).waitOffer;
  }
}

class BuyOrderFilterWaitingReceive implements OrderListFilter {
  @override
  int? get toServerStatus => OrderStatusEnum.waitReceive.statusCode;

  @override
  String getName(BuildContext context) {
    return S.of(context).waitReceive;
  }
}

class BuyOrderFilterSuccess implements OrderListFilter {
  @override
  int? get toServerStatus => OrderStatusEnum.tradeSuccess.statusCode;

  @override
  String getName(BuildContext context) {
    return S.of(context).tradeSuc;
  }
}

class BuyOrderFilterFinished implements OrderListFilter {
  @override
  int? get toServerStatus => OrderStatusEnum.tradeError.statusCode;

  @override
  String getName(BuildContext context) {
    return S.of(context).tradeEnd;
  }
}

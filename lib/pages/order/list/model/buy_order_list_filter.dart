import 'package:cs2go_app/pages/order/order_status_enum.dart';

import 'order_list_filter.dart';

class BuyOrderFilterAll implements OrderListFilter {
  @override
  String get name => "全部";

  @override
  int? get toServerStatus => null;
}

class BuyOrderFilterWaitingPay implements OrderListFilter {
  @override
  String get name => '等待支付';

  @override
  int? get toServerStatus => OrderStatusEnum.waitPay.statusCode;
}

class BuyOrderFilterWaitingSendOffer implements OrderListFilter {
  @override
  String get name => '等待报价';

  @override
  int? get toServerStatus => OrderStatusEnum.waitSend.statusCode;
}

class BuyOrderFilterWaitingReceive implements OrderListFilter {
  @override
  String get name => '等待收货';

  @override
  int? get toServerStatus => OrderStatusEnum.waitReceive.statusCode;
}

class BuyOrderFilterSuccess implements OrderListFilter {
  @override
  String get name => '交易成功';

  @override
  int? get toServerStatus => OrderStatusEnum.tradeSuccess.statusCode;
}

class BuyOrderFilterFinished implements OrderListFilter {
  @override
  String get name => '交易结束';

  @override
  int? get toServerStatus => OrderStatusEnum.tradeError.statusCode;
}

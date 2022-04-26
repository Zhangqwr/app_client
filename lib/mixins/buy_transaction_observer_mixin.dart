import 'dart:async';

import 'package:cs2go_app/events/buy_success_event.dart';
import 'package:cs2go_app/events/market_not_exist_event.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:flutter/cupertino.dart';

/// 购买事件观察者
mixin BuyTransactionObserverMixin<T extends StatefulWidget> on State<T> {
  StreamSubscription<BuySuccessEvent>? _successSubscription;
  StreamSubscription<MarketNotExistEvent>? _marketNotExistSubscription;
  @override
  void initState() {
    super.initState();
    _successSubscription = eventBusUtil.on<BuySuccessEvent>((event) {
      onPaySuccess(event.appAsset, event.appAsset);
    });

    _marketNotExistSubscription = eventBusUtil.on<MarketNotExistEvent>((event) {
      onPayItemNotFound();
    });
  }

  @override
  void dispose() {
    _successSubscription?.cancel();
    _marketNotExistSubscription?.cancel();
    super.dispose();
  }

  /// for override
  ///

  onPayItemNotFound() {}

  onPaySuccess(String appAsset, String orderId) {}
}

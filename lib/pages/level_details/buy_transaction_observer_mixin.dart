import 'dart:async';

import 'package:cs2go_app/events/buy_success_event.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:flutter/cupertino.dart';

/// 购买事件观察者
mixin BuyObserverMixin<T extends StatefulWidget> on State<T> {
  StreamSubscription<BuySuccessEvent>? _successSubscription;
  @override
  void initState() {
    super.initState();
    _successSubscription = eventBusUtil.on<BuySuccessEvent>((event) {
      onPaySuccess(event.appAsset, event.appAsset);
    });
  }

  @override
  void dispose() {
    _successSubscription?.cancel();
    super.dispose();
  }

  /// override
  onPaySuccess(String appAsset, String orderId) {}
}

import 'dart:async';

import 'package:cs2go_app/events/want_not_exist_event.dart';
import 'package:cs2go_app/events/want_offer_success_event.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:flutter/cupertino.dart';

/// 供应事件观察者
mixin SupplyTransactionObserverMixin<T extends StatefulWidget> on State<T> {
  StreamSubscription<WantNotExistEvent>? _wantNotExistSubscription;
  StreamSubscription<WantOfferSuccessEvent>? _wantOfferSuccessSubscription;
  @override
  void initState() {
    super.initState();

    _wantNotExistSubscription = eventBusUtil.on<WantNotExistEvent>((event) {
      onSupplyItemNotFound();
    });

    _wantOfferSuccessSubscription = eventBusUtil.on<WantOfferSuccessEvent>((e) {
      onSupplySuccess();
    });
  }

  @override
  void dispose() {
    _wantNotExistSubscription?.cancel();
    _wantOfferSuccessSubscription?.cancel();
    super.dispose();
  }

  /// for override

  onSupplyItemNotFound() {}

  onSupplySuccess() {}
}

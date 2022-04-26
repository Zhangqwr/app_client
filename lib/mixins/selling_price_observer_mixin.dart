import 'dart:async';

import 'package:cs2go_app/events/modify_price_event.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:flutter/cupertino.dart';

/// 售价变化
mixin SellingPriceObserverMixin<T extends StatefulWidget> on State<T> {
  /// 监听改价成功通知
  StreamSubscription<ModifyPriceEvent>? _modifyPriceSubscription;
  @override
  void initState() {
    super.initState();
    _modifyPriceSubscription = eventBusUtil.on<ModifyPriceEvent>((event) {
      onSellingPriceChanged();
    });
  }

  @override
  void dispose() {
    _modifyPriceSubscription?.cancel();
    super.dispose();
  }

  /// for override

  onSellingPriceChanged() {}
}

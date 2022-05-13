import 'dart:async';

import 'package:cs2go_app/events/login_event.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:flutter/cupertino.dart';
import 'package:openapi/openapi.dart';

mixin UserObserverMixin<T extends StatefulWidget> on State<T> {
  StreamSubscription<LoginEvent>? _loginSubscription;
  @override
  void initState() {
    super.initState();
    _loginSubscription = eventBusUtil.on<LoginEvent>((event) {
      onUserLogin(event.user);
    });
  }

  @override
  void dispose() {
    _loginSubscription?.cancel();
    super.dispose();
  }

  /// for override

  onUserLogin(Account user) {}
}

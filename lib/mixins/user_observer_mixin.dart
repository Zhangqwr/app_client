import 'dart:async';

import 'package:cs2go_app/events/login_event.dart';
import 'package:cs2go_app/events/logout_event.dart';
import 'package:cs2go_app/pages/login/model/login_data.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:flutter/cupertino.dart';

mixin UserObserverMixin<T extends StatefulWidget> on State<T> {
  StreamSubscription<LoginEvent>? _loginSubscription;
  StreamSubscription<LogoutEvent>? _logoutSubscription;
  @override
  void initState() {
    super.initState();
    _loginSubscription = eventBusUtil.on<LoginEvent>((event) {
      onUserLogin(event.user);
    });
    _logoutSubscription = eventBusUtil.on<LogoutEvent>((event) {
      onUserLogout();
    });
  }

  @override
  void dispose() {
    _loginSubscription?.cancel();
    _logoutSubscription?.cancel();
    super.dispose();
  }

  /// for override

  onUserLogin(LoginData user) {}

  onUserLogout() {}
}

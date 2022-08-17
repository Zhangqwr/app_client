import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';

mixin NetworkAutoReconnectMixin<T extends StatefulWidget> on State<T> {
  ConnectivityResult? _lastResult;
  StreamSubscription<ConnectivityResult>? _connectivitySubscription;
  @override
  initState() {
    super.initState();

    _connectivitySubscription = Connectivity()
        .onConnectivityChanged
        .throttle(
          (v) => TimerStream(v, Duration(milliseconds: 300)),
          leading: false,
          trailing: true,
        )
        .listen(_onConnectivityResultChanged);
  }

  @override
  dispose() {
    super.dispose();
    _connectivitySubscription?.cancel();
  }

  _onConnectivityResultChanged(ConnectivityResult result) {
    onNetworkConnectionChanged(_lastResult, result);
    _lastResult = result;
  }

  onNetworkConnectionChanged(ConnectivityResult? from, ConnectivityResult to) {}
}

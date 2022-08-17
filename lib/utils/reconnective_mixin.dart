import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:flutter/material.dart';

mixin NetworkAutoReconnectMixin<T extends StatefulWidget> on State<T> {
  ConnectivityResult? _lastResult;
  StreamSubscription<ConnectivityResult>? _connectivitySubscription;
  @override
  initState() {
    super.initState();

    _connectivitySubscription = Connectivity()
        .onConnectivityChanged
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

import 'dart:async';

import 'package:cs2go_app/packages/counter/counter.dart';
import 'package:cs2go_app/packages/counter/src/configuration_controller.dart';
import 'package:flutter/cupertino.dart';

/// Configuration 为该控件使用的配置。为null说明未初始化完成，可返回占位视图。
typedef CounterWidgetBuilder = Widget Function(
    BuildContext context, int? second);

/// 超时回调
typedef CounterExpired = void Function();

class Counter extends StatefulWidget {
  final CounterWidgetBuilder builder;

  /// 唯一标识。根据此标识区分不同的Counter配置。
  /// 若此Widget销毁，再次创建时传入之前的id，即可继续计时。
  final String id;

  /// 计时时间
  final int seconds;

  /// 超时回调
  final CounterExpired? onExpired;

  const Counter({
    Key? key,
    required this.id,
    required this.seconds,
    required this.builder,
    this.onExpired,
  }) : super(key: key);

  @override
  State<Counter> createState() => _CounterState();

  /// 计时器是否正在计时
  /// id 计时器绑定的id
  /// 返回值 true表示正常计时，false表示计时已失效，需要重新计时
  static Future<bool> counterIsEffective({required String id}) async {
    await controller.ready();
    final remain = await controller.get(id)?.remaining();
    if (remain != null) {
      if (remain >= 0) {
        return true;
      } else {
        controller.remove(id);
      }
    }
    return false;
  }
}

class _CounterState extends State<Counter> {
  /// 定时器，触发固定时间刷新
  Timer? _timer;

  /// 该控件使用的配置。为null说明为初始化完成
  Configuration? _configuration;

  Future<int>? _future;

  _setFuture(Future<int>? future) {
    _future = future;
    _future?.then((value) {
      if (value < 0) {
        _onExpired();
      }
    });
  }

  _startTimer() {
    _timer ??= Timer.periodic(const Duration(seconds: 1), (timer) async {
      if (_configuration == null) {
        _stopTimer();
        return;
      }
      setState(() {
        _setFuture(_configuration?.remaining());
      });
    });
  }

  _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  _onExpired() {
    _stopTimer();
    controller.remove(widget.id);
    widget.onExpired?.call();
  }

  _initController() async {
    await controller.ready();
    var config = controller.get(widget.id);
    if (config == null) {
      config = Configuration(times: widget.seconds);
      controller.set(config, byKey: widget.id);
    }
    _configuration = config;
    setState(() {
      _setFuture(config!.remaining());
    });
    _startTimer();
  }

  @override
  void initState() {
    super.initState();
    _initController();
  }

  @override
  void dispose() {
    _stopTimer();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_future == null) {
      return widget.builder(context, null);
    }

    return FutureBuilder<int>(
      future: _future,
      builder: (c, s) {
        return widget.builder(c, s.data);
      },
    );
  }
}

import 'dart:async';

import 'package:flutter/cupertino.dart';

/// 多 widget 切换组件
class StreamWidgetSwitcher extends StatefulWidget {
  const StreamWidgetSwitcher({Key? key, required this.stream})
      : super(key: key);

  final Stream<Widget> stream;

  @override
  State<StreamWidgetSwitcher> createState() => _StreamWidgetSwitcherState();
}

class _StreamWidgetSwitcherState extends State<StreamWidgetSwitcher> {
  StreamSubscription<Widget>? _subscription;
  late Widget _widget;

  @override
  void initState() {
    super.initState();
    _subscription = widget.stream.listen((value) {
      setState(() => _widget = value);
    });
  }

  @override
  void dispose() {
    super.dispose();
    _subscription?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      child: _widget,
    );
  }
}

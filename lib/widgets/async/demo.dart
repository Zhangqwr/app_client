import 'dart:async';

import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/widgets/async/loadable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AsyncWidgetDemoPage extends StatefulWidget {
  static const String routeName = "/demos/async";

  const AsyncWidgetDemoPage({Key? key}) : super(key: key);

  @override
  State<AsyncWidgetDemoPage> createState() => _AsyncWidgetDemoPageState();
}

class _AsyncWidgetDemoPageState extends State<AsyncWidgetDemoPage> {
  final StreamController<bool> _controller = StreamController()..add(false);
  int times = 0;

  @override
  void reassemble() {
    super.reassemble();
    _update();
  }

  _update() {
    times += 1;
    _controller.add(times % 2 == 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        title: const Text('异步组件'),
      ),
      body: ListView(
        children: [
          Loadable(
            loading: _controller.stream,
            builder: (ctx) {
              return Container(
                color: Colors.deepPurple,
                height: 60,
                width: 100,
                child: CupertinoButton(
                  onPressed: _update,
                  child: const Text(
                    'Refresh',
                    style: TextStyle(color: Colors.amber),
                  ),
                ),
              );
            },
          ),
          const SizedBox(
            height: 50,
          ),
          CupertinoButton(
              child: const Text(
                'Click',
                style: TextStyle(color: Colors.deepPurple),
              ),
              onPressed: _update),
        ],
      ),
    );
  }
}

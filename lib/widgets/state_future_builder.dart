import 'package:cs2go_app/constants/colors.dart';
import 'package:flutter/material.dart';

/// 将future builder的状态解析，对应固定的 Widget builder
///

typedef BusyWidgetBuilder = Widget Function(BuildContext context);
typedef ErrorWidgetBuilder = Widget Function(
    BuildContext context, Object error);
typedef NormalWidgetBuilder<T> = Widget Function(BuildContext context, T data);

class StateFutureBuilder<T> extends StatelessWidget {
  static Widget defaultBusyWidgetBuilder(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(
        color: AppColors.primaryYellow,
      ),
    );
  }

  static Widget defaultErrorWidgetBuilder(BuildContext context, Object error) {
    return Center(
      child: Text('出错啦！\n' + error.toString().substring(0, 200)),
    );
  }

  const StateFutureBuilder({
    Key? key,
    this.busyWidgetBuilder = StateFutureBuilder.defaultBusyWidgetBuilder,
    this.errorWidgetBuilder = StateFutureBuilder.defaultErrorWidgetBuilder,
    required this.builder,
    this.future,
  }) : super(key: key);

  final Future<T>? future;
  final BusyWidgetBuilder busyWidgetBuilder;
  final ErrorWidgetBuilder errorWidgetBuilder;
  final NormalWidgetBuilder<T> builder;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: future,
      builder: (BuildContext context, AsyncSnapshot<T> snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return busyWidgetBuilder(context);
        }
        if (snapshot.hasError) {
          return errorWidgetBuilder(context, snapshot.error!);
        }
        return builder(context, snapshot.data!);
      },
    );
  }
}

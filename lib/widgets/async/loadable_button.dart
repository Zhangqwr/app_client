import 'package:cs2go_app/widgets/async/stream_widget_switcher.dart';
import 'package:flutter/material.dart';

typedef LoadableButtonBuilder = Widget Function(BuildContext context);

class LoadableButton extends StatelessWidget {
  const LoadableButton(
      {Key? key,
      required this.loading,
      required this.builder,
      this.loadingSize = 25})
      : super(key: key);

  final Stream<bool> loading;
  final LoadableButtonBuilder builder;
  final double loadingSize;

  @override
  Widget build(BuildContext context) {
    return StreamWidgetSwitcher(
      stream: loading.map(
        (event) => event ? _buildLoading() : builder(context),
      ),
    );
  }

  Widget _buildLoading() {
    return SizedBox(
      width: loadingSize,
      height: loadingSize,
      child: const CircularProgressIndicator(
        strokeWidth: 2,
      ),
    );
  }
}

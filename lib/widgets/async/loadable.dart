import 'package:cs2go_app/widgets/async/stream_widget_switcher.dart';
import 'package:flutter/material.dart';

/// normal status content builder
typedef LoadableNormalBuilder = Widget Function(BuildContext context);

/// 支持动态loading的基础组件
class Loadable extends StatelessWidget {
  const Loadable(
      {Key? key,
      required this.loading,
      required this.builder,
      this.loadingSize = 25})
      : super(key: key);

  /// loading event stream
  final Stream<bool> loading;

  /// widget builder
  final LoadableNormalBuilder builder;

  /// size of loading widget
  final double loadingSize;

  @override
  Widget build(BuildContext context) {
    return StreamWidgetSwitcher(
      stream: loading.map(
        (loading) => _buildContent(context, loading),
      ),
    );
  }

  Widget _buildContent(BuildContext context, bool loading) {
    final widget = builder(context);
    if (!loading) {
      return widget;
    }
    return Stack(
      children: [
        ColorFiltered(
          colorFilter: ColorFilter.mode(
              Colors.white.withOpacity(0.65), BlendMode.dstATop),
          child: widget,
        ),
        Positioned.fill(
          child: Center(
            child: _buildLoading(),
          ),
        ),
      ],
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

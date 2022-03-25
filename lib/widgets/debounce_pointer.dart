import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/rendering.dart';

/// unfinished
class DebouncePointer extends SingleChildRenderObjectWidget {
  const DebouncePointer({
    Key? key,
    Widget? child,
    this.interval = const Duration(milliseconds: 100),
  }) : super(key: key, child: child);

  final Duration interval;

  @override
  RenderDebouncePointer createRenderObject(BuildContext context) {
    return RenderDebouncePointer(interval);
  }
}

class RenderDebouncePointer extends RenderProxyBox {
  final Duration interval;

  RenderDebouncePointer(this.interval);

  @override
  void handleEvent(PointerEvent event, covariant HitTestEntry entry) {
    Log.d(event);
    if (event is PointerUpEvent) {
      Log.d('PointerUpEvent');
    }

    super.handleEvent(event, entry as BoxHitTestEntry);
  }
}

class XX extends StatelessWidget {
  const XX({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AbsorbPointer(
      child: Container(),
    );
  }
}

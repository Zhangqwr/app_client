import 'dart:async';

typedef VoidCallback = Function();

/// 防抖函数。
/// TODO: 优化增加前置触发
VoidCallback debounce(VoidCallback? fn,
    [Duration t = const Duration(milliseconds: 150)]) {
  Timer? _debounce;
  return () {
    if (fn == null) {
      return;
    }
    if (_debounce?.isActive ?? false) _debounce?.cancel();

    _debounce = Timer(t, () {
      fn();
    });
  };
}

/// 节流函数
VoidCallback throttle(VoidCallback? fn,
    [Duration t = const Duration(milliseconds: 150)]) {
  Timer? _debounce;
  return () {
    if (fn == null) {
      return;
    }
    if ((_debounce?.isActive ?? false)) return;

    fn();

    _debounce ??= Timer(t, () {
      _debounce?.cancel();
      _debounce = null;
    });
  };
}

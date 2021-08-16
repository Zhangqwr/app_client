import 'dart:async';

export 'tool/perm_util.dart' show PermUtil;

/// 防抖函数
Function debounce(Function fn, [int t = 30]) {
  Timer? _debounce;
  return (data) {
    if (_debounce!.isActive) _debounce!.cancel();

    _debounce = Timer(Duration(milliseconds: t), () {
      fn(data);
    });
  };
}

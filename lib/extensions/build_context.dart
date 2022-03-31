import 'package:flutter/cupertino.dart';

extension BuildContextExtension on BuildContext {
  /// 收起键盘
  Future<void> hideKeyboard() async {
    FocusScope.of(this).requestFocus(FocusNode());

    // 原始代码
    // FocusScopeNode currentFocus = FocusScope.of(context);
    // FocusNode? primaryFocus = FocusManager.instance.primaryFocus;
    // if (!currentFocus.hasPrimaryFocus &&
    //     currentFocus.focusedChild != null &&
    //     primaryFocus != null) {
    //   primaryFocus.unfocus();
    // }
  }
}

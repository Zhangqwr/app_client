import 'dart:async';

import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:flutter/material.dart';

DialogRoute<bool>? _dialogRoute;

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

  /// 显示loading。
  /// 返回是否显示成功。true 表示显示成功，false 表示已经有loading
  Future<bool?> presentLoading() {
    if (_dialogRoute != null) {
      return Future.value(false);
    }
    _dialogRoute = DialogRoute(
      context: this,
      builder: (BuildContext context) {
        return showPlaceholderLoading(context: context);
      },
      barrierColor: const Color(0x4D000000),
      barrierDismissible: false,
      barrierLabel: "LoadingBarrier",
      useSafeArea: true,
      settings: RouteSettings(name: "LoadingRoute"),
      themes: InheritedTheme.capture(
        from: this,
        to: Navigator.of(
          this,
          rootNavigator: true,
        ).context,
      ),
      anchorPoint: null,
    );
    return Navigator.of(this, rootNavigator: true).push<bool>(_dialogRoute!);
  }

  dismissLoading() {
    if (_dialogRoute == null) {
      return;
    }
    Navigator.of(this).pop(true);
    _dialogRoute = null;
  }
}

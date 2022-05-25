import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:flutter/material.dart';

class StaticLoading {
  BuildContext? dialogLoadingContext;
  bool showingDialogLoading = false;
  int count = 0;
}

StaticLoading staticLoading = StaticLoading();

// 给context扩展出通用Loading
extension ExtensionContextLoading on BuildContext {
  /*
  展示Loading
   */
  void showLoading() {
    if (staticLoading.count < 0) {
      staticLoading.count = 0;
    }
    staticLoading.count += 1;
    // 正在展示
    if (staticLoading.showingDialogLoading == true) {
      return;
    }
    staticLoading.showingDialogLoading = true;
    staticLoading.dialogLoadingContext = this;
    showDialog(
        barrierDismissible: false,
        barrierColor: const Color(0x4D000000),
        context: staticLoading.dialogLoadingContext!,
        builder: (BuildContext context) {
          return showPlaceholderLoading(context: context);
        }).then((value) {
      staticLoading.showingDialogLoading = false;
      staticLoading.dialogLoadingContext = null;
    });
  }

  /*
  收起Loading
   */
  void hideLoading() {
    staticLoading.count -= 1;
    if (staticLoading.count > 0) {
      return;
    }
    // 没有正在展示
    if (staticLoading.showingDialogLoading == false) {
      return;
    }
    // context无效
    if (staticLoading.dialogLoadingContext == null) {
      return;
    }
    Navigator.pop(staticLoading.dialogLoadingContext!, true);
  }
}

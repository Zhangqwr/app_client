import 'package:cs2go_app/constants/colors.dart';
import 'package:flutter/material.dart';

class StaticLoading {
  BuildContext? dialogLoadingContext;
  bool showingDialogLoading = false;
}

StaticLoading staticLoading = StaticLoading();

// 给context扩展出通用Loading
extension ExtensionContextLoading on BuildContext {
  /*
  展示Loading
   */
  void showLoading() {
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
          return const Center(
              child: CircularProgressIndicator(
            strokeWidth: 3.0,
            // backgroundColor: Colors.blue,
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryYellow),
          ));
        }).then((value) {
      staticLoading.showingDialogLoading = false;
      staticLoading.dialogLoadingContext = null;
    });
  }

  /*
  收起Loading
   */
  void hideLoading() {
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

import 'package:cs2go_app/constants/colors.dart';
import 'package:flutter/material.dart';

class GlobalStore extends ChangeNotifier {
  late PageController barTabsController;
  bool _grayTheme = false;
  BuildContext? _dialogLoadingContext;
  bool _showingDialogLoading = false;

  /// 保存页面控制器
  void saveController(PageController barTabsCont) =>
      barTabsController = barTabsCont;

  /// 获取BarTabs的Controller控制器
  PageController get getBarTabsCont => barTabsController;

  /// 是否显示灰度模式主题，true为灰度, false显示原有主题颜色
  bool setGrayTheme([bool flag = false]) {
    _grayTheme = flag;
    notifyListeners();
    return _grayTheme;
  }

  /// 是否是灰度模式(一般特殊纪念日使用)
  bool get getGrayTheme => _grayTheme;

  /*
  显示全局的Loading
  用法：Provider.of<GlobalStore>(context, listen: false).showLoading(context);
   */
  void showLoading(BuildContext? context) {
    // 正在展示
    if (_showingDialogLoading == true) {
      return;
    }
    // context无效
    if (context == null) {
      return;
    }
    _showingDialogLoading = true;
    _dialogLoadingContext = context;

    showDialog(
        barrierDismissible: false,
        barrierColor: Color(0x4D000000),
        context: _dialogLoadingContext!,
        builder: (BuildContext context) {
          return Center(
              child: Container(
            // width: 80,height: 80,
            child: CircularProgressIndicator(
              strokeWidth: 3.0,
              // backgroundColor: Colors.blue,
              valueColor:
                  new AlwaysStoppedAnimation<Color>(AppColors.primaryYellow),
            ),
          ));
        }).then((value) {
      _showingDialogLoading = false;
      _dialogLoadingContext = null;
    });
  }

  /*
  隐藏全局的Loading（只能在跟显示在同一个页面上调用，当前正在显示的页面）
  用法：Provider.of<GlobalStore>(context, listen: false).showLoading(context);
   */
  void hideLoading() {
    // 没有正在展示
    if (_showingDialogLoading == false) {
      print(1);
      return;
    }
    // context无效
    if (_dialogLoadingContext == null) {
      print(1);
      return;
    }
    print(3);
    Navigator.maybePop(_dialogLoadingContext!);
  }
}

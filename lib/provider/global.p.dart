import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GlobalStore extends ChangeNotifier {
  late PageController barTabsController;
  bool _grayTheme = false;
  BuildContext? _dialogLoadingContext;

  BuildContext? get dialogLoadingContext => _dialogLoadingContext;
  bool _showingDialogLoading = false;

  bool get showingDialogLoading => _showingDialogLoading;

  // 首页TabBar选中Index
  int _tabBarCurrentIndex = 0;

  int get tabBarCurrentIndex => _tabBarCurrentIndex;

  // 首页TabBar相关的分页控制器
  final _tabBarPageController = PageController(initialPage: 0);

  PageController get tabBarPageController => _tabBarPageController;

  /*
  设置首页底部TabBar选中
   */
  void setTabBarCurrentIndex(int currentIndex) {
    _tabBarCurrentIndex = currentIndex;
    _tabBarPageController.jumpToPage(_tabBarCurrentIndex);
    notifyListeners();
  }

  void setShowingDialogLoading(bool showingDialogLoading) {
    _showingDialogLoading = showingDialogLoading;
  }

  void setDialogLoadingContext(BuildContext? dialogLoadingContext) {
    _dialogLoadingContext = dialogLoadingContext;
  }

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
  static showLoading(BuildContext? context) {
    // context无效
    if (context == null) {
      return;
    }
    var model = Provider.of<GlobalStore>(context, listen: false);

    // 正在展示
    if (model.showingDialogLoading == true) {
      return;
    }
    model.setShowingDialogLoading(true);
    model.setDialogLoadingContext(context);
    showDialog(
        barrierDismissible: false,
        barrierColor: const Color(0x4D000000),
        context: model.dialogLoadingContext!,
        builder: (BuildContext context) {
          return const Center(
              child: CircularProgressIndicator(
            strokeWidth: 3.0,
            // backgroundColor: Colors.blue,
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryYellow),
          ));
        }).then((value) {
      model.setShowingDialogLoading(false);
      model.setDialogLoadingContext(null);
    });
  }

  /*
  隐藏全局的Loading（只能在跟显示在同一个页面上调用，当前正在显示的页面）
  用法：Provider.of<GlobalStore>(context, listen: false).showLoading(context);
   */
  static hideLoading(BuildContext? context) {
    // context无效
    if (context == null) {
      return;
    }
    var model = Provider.of<GlobalStore>(context, listen: false);
    // 没有正在展示
    if (model.showingDialogLoading == false) {
      return;
    }
    // context无效
    if (model.dialogLoadingContext == null) {
      return;
    }
    Navigator.maybePop(model.dialogLoadingContext!)
        .then((value) {})
        .catchError((e) {
      // 刚显示Loading后立马收起，可能造成收起失败，此时需要延时再收起一次
      Flog('Loading收起失败，再试一次');
      Future.delayed(const Duration(milliseconds: 100), () {
        Navigator.maybePop(model.dialogLoadingContext!);
      });
    });
  }
}

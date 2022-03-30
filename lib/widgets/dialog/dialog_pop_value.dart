/// 弹窗，用户退出的携带值
abstract class DialogPopValue {}

/// 点击了确认退出
class DialogPopValueOk implements DialogPopValue {}

/// 点击了取消退出
class DialogPopValueCancel implements DialogPopValue {}

/// 导航到了其他页面
class DialogPopValueNavigate implements DialogPopValue {
  /// 导航到的界面路由
  String routeName;

  DialogPopValueNavigate({required this.routeName});
}

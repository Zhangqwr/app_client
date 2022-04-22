/// 切换首页TabBar选中Item
class TabBarSelectChangeEvent {
  /// 在mainTabRoutes中配置的path；如 RouteName.homeTab
  final String tab;

  TabBarSelectChangeEvent(this.tab);
}

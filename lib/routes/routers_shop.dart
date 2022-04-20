import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/shop/shop_setting.dart';
import 'package:cs2go_app/routes/auth_route_guard.dart';
import 'package:cs2go_app/routes/event_tracker_auth_route_guard.dart';

/// 库存相关路由
const shopRoutes = <AutoRoute>[
  AutoRoute(
    path: ShopRoutesName.shopSetting,
    page: ShopSettingPage,
    guards: [AuthGuard, EventTrackerAutoGuard],
  ),
];

abstract class ShopRoutesName {
  /// 店铺设置
  static const String shopSetting = "shop/setting";
}

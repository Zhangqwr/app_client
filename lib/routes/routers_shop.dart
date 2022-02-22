import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/shop/shop_setting.dart';

/// 库存相关路由
const shopRoutes = <AutoRoute>[
  AutoRoute(
    path: ShopRoutesName.shopSetting,
    page: ShopSettingPage,
  ),
];

abstract class ShopRoutesName {
  /// 店铺设置
  static const String shopSetting = "shop/setting";
}

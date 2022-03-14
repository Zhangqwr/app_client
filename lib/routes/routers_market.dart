import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/market/type_detail_page.dart';
import 'package:cs2go_app/routes/route_name.dart';

/*
商城有关页面的路由配置
 */
const marketRoutes = <AutoRoute>[
  AutoRoute(path: RouteName.typeDetailPage, page: TypeDetailPage),
];

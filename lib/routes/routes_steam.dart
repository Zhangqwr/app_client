/*
工具有关页面的路由配置（没有具体归属，处理特定功能）
 */
import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/browser/reveal_steam_url_page.dart';
import 'package:cs2go_app/pages/browser/steam_apikey_update_page.dart';
import 'package:cs2go_app/pages/browser/steam_cookie_update_page.dart';
import 'package:cs2go_app/pages/browser/steam_inventory_update_page.dart';
import 'package:cs2go_app/pages/browser/steam_trade_offer_handler_page.dart';
import 'package:cs2go_app/pages/browser/steam_tradeoffer_update_page.dart';
import 'package:cs2go_app/routes/auth_route_guard.dart';
import 'package:cs2go_app/routes/route_name.dart';

const steamRoutes = <AutoRoute>[
  AutoRoute(
    path: RouteName.steamUpdateTradeOffer,
    guards: [AuthGuard],
    page: SteamTradeOfferUpdatePage,
  ),
  AutoRoute(
    path: RouteName.steamUpdateApiKey,
    guards: [AuthGuard],
    page: SteamApiKeyUpdatePage,
  ),
  AutoRoute(
    path: RouteName.steamUpdateInventoryPublic,
    guards: [AuthGuard],
    page: SteamInventoryUpdatePage,
  ),
  AutoRoute(
    path: RouteName.steamUpdateCookie,
    guards: [AuthGuard],
    page: SteamCookieUpdatePage,
  ),
  AutoRoute(
    path: RouteName.revealSteamURL,
    guards: [AuthGuard],
    page: RevealSteamURLPage,
  ),
  AutoRoute(
    path: RouteName.handleSteamTradeOffer,
    guards: [AuthGuard],
    page: SteamTradeOfferHandlerPage,
  ),
];

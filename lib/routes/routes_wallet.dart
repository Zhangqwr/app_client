import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/wallet/recharge_log_page.dart';
import 'package:cs2go_app/pages/wallet/wallet.dart';
import 'package:cs2go_app/pages/wallet/wallet_flow_log.dart';
import 'package:cs2go_app/pages/wallet/withdraw_log_page.dart';
import 'package:cs2go_app/routes/route_name.dart';

import 'auth_route_guard.dart';
import 'event_tracker_auth_route_guard.dart';

const walletRoutes = [
  AutoRoute(
    path: RouteName.myWallet,
    guards: [
      AuthGuard,
      EventTrackerAutoGuard,
    ],
    page: WalletPage,
  ),
  AutoRoute(
    path: RouteName.flowLog,
    guards: [AuthGuard, EventTrackerAutoGuard],
    page: WalletFlowLogPage,
  ),
  AutoRoute(
    path: RouteName.chargeLog,
    guards: [AuthGuard, EventTrackerAutoGuard],
    page: RechargeLogPage,
  ),
  AutoRoute(
    path: RouteName.withdrawLog,
    guards: [AuthGuard, EventTrackerAutoGuard],
    page: WithdrawLogPage,
  ),
];

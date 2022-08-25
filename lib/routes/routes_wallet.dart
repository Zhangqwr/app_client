import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/wallet/add_bank_card.dart';
import 'package:cs2go_app/pages/wallet/pay_result.dart';
import 'package:cs2go_app/pages/wallet/prompt_pay.dart';
import 'package:cs2go_app/pages/wallet/recharge_log_page.dart';
import 'package:cs2go_app/pages/wallet/wallet.dart';
import 'package:cs2go_app/pages/wallet/wallet_flow_log.dart';
import 'package:cs2go_app/pages/wallet/withdraw_log_page.dart';
import 'package:cs2go_app/routes/route_name.dart';

import '../pages/wallet/true_money.dart';
import 'auth_route_guard.dart';

const walletRoutes = [
  AutoRoute(
    path: RouteName.myWallet,
    guards: [
      AuthGuard,
    ],
    page: WalletPage,
  ),
  AutoRoute(
    path: RouteName.flowLog,
    guards: [AuthGuard],
    page: WalletFlowLogPage,
  ),
  AutoRoute(
    path: RouteName.chargeLog,
    guards: [AuthGuard],
    page: RechargeLogPage,
  ),
  AutoRoute(
    path: RouteName.withdrawLog,
    guards: [AuthGuard],
    page: WithdrawLogPage,
  ),
  AutoRoute(
    path: RouteName.promptPay,
    guards: [
      AuthGuard,
    ],
    page: PromptPayPage,
  ),
  AutoRoute(
    path: RouteName.trueMoney,
    guards: [
      AuthGuard,
    ],
    page: TrueMoneyPage,
  ),
  AutoRoute(
    path: RouteName.payResult,
    guards: [
      AuthGuard,
    ],
    page: PayResultPage,
  ),
  AutoRoute(
    path: RouteName.addBankCard,
    guards: [
      AuthGuard,
    ],
    page: AddBankCardPage,
  ),
];

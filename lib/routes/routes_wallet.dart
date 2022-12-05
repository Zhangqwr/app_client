import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/wallet/add_bank_card.dart';
import 'package:cs2go_app/pages/wallet/pay_result.dart';
import 'package:cs2go_app/pages/wallet/prompt_pay.dart';
import 'package:cs2go_app/pages/wallet/recharge_log_page.dart';
import 'package:cs2go_app/pages/wallet/wallet.dart';
import 'package:cs2go_app/pages/wallet/wallet_flow_log.dart';
import 'package:cs2go_app/pages/wallet/withdraw_log_page.dart';

import '../pages/wallet/true_money.dart';
import 'auth_route_guard.dart';

abstract class WalletRouteNames {
  /// 我的钱包
  static const String myWallet = '/my/wallet';
  static const String flowLog = "/my/wallet/flow";
  // 充值记录
  static const String chargeLog = "/my/wallet/charge";
  static const String withdrawLog = "/wallet/withdraw/log";
  static const String promptPay = '/my/wallet/promptPay';
  static const String trueMoney = '/my/wallet/trueMoney';
  static const String payResult = '/my/wallet/payResult';

  static const String addBankCard = '/my/wallet/addBankCard';
}

const walletRoutes = [
  AutoRoute(
    path: WalletRouteNames.myWallet,
    guards: [
      AuthGuard,
    ],
    page: WalletPage,
  ),
  AutoRoute(
    path: WalletRouteNames.flowLog,
    guards: [AuthGuard],
    page: WalletFlowLogPage,
  ),
  AutoRoute(
    path: WalletRouteNames.chargeLog,
    guards: [AuthGuard],
    page: RechargeLogPage,
  ),
  AutoRoute(
    path: WalletRouteNames.withdrawLog,
    guards: [AuthGuard],
    page: WithdrawLogPage,
  ),
  AutoRoute(
    path: WalletRouteNames.promptPay,
    guards: [
      AuthGuard,
    ],
    page: PromptPayPage,
  ),
  AutoRoute(
    path: WalletRouteNames.trueMoney,
    guards: [
      AuthGuard,
    ],
    page: TrueMoneyPage,
  ),
  AutoRoute(
    path: WalletRouteNames.payResult,
    guards: [
      AuthGuard,
    ],
    page: PayResultPage,
  ),
  AutoRoute(
    path: WalletRouteNames.addBankCard,
    guards: [
      AuthGuard,
    ],
    page: AddBankCardPage,
  ),
];

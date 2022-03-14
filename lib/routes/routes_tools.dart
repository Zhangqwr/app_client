import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/myself/quotation_assistant/transaction_quotation_assistant.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/routes/routers.dart';

/*
工具有关页面的路由配置（没有具体归属，处理特定功能）
 */
const toolsRoutes = <AutoRoute>[
  AutoRoute(
      path: RouteName.transactionQuotationAssistant,
      guards: [AuthGuard],
      page: TransactionQuotationAssistantPage),
];

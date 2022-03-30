library requirement_checker;

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/api/server_error_code.dart';
import 'package:cs2go_app/dialogs/account_forbidden_dialog.dart';
import 'package:cs2go_app/dialogs/buy_forbidden_dialog.dart';
import 'package:cs2go_app/dialogs/inventory_full_dialog.dart';
import 'package:cs2go_app/dialogs/offer_forbidden_dialog.dart';
import 'package:cs2go_app/dialogs/shop_forbidden_dialog.dart';
import 'package:cs2go_app/dialogs/steam_apikey_invalid_dialog.dart';
import 'package:cs2go_app/dialogs/steam_cookie_invalid_dialog.dart';
import 'package:cs2go_app/dialogs/steam_inventory_invalid_dialog.dart';
import 'package:cs2go_app/dialogs/steam_trade_link_invalid_dialog.dart';
import 'package:cs2go_app/dialogs/too_much_order_dialog.dart';
import 'package:cs2go_app/dialogs/too_much_tradeoffer_dialog.dart';
import 'package:cs2go_app/dialogs/too_much_waiting_pay_dialog.dart';
import 'package:cs2go_app/dialogs/too_much_want_by_accessory_dialog.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:openapi/openapi.dart';

part './items/accessory_want_buffer_processor.dart';
part './items/account_processor.dart';
part './items/buy_processor.dart';
part './items/inventory_buffer_processor.dart';
part './items/login_processor.dart';
part './items/offer_processor.dart';
part './items/order_buffer_processor.dart';
part './items/payment_buffer_processor.dart';
part './items/requirement_item_processor.dart';
part './items/shop_processor.dart';
part './items/steam_apikey_processor.dart';
part './items/steam_cookie_processor.dart';
part './items/steam_inventory_public_processor.dart';
part './items/steam_trade_link_processor.dart';
part './items/trade_offer_buffer_processor.dart';
part './requirement_item.dart';

/// 异常状态检查器。
class RequirementChecker {
  /// 需要检查的项目。默认全部检查。在所有检查项目中，只提醒第一个未通过的项目。
  final List<RequirementItem> items;

  RequirementChecker.only({
    required this.items,
  });

  RequirementChecker({
    this.items = RequirementItem.values,
  });

  List<RequirementItemProcessor<dynamic>> get processorPool => [
        LoginProcessor(),
        AccountProcessor(),
        BuyProcessor(),
        InventoryBufferProcessor(),
        OrderBufferProcessor(),
        PaymentBufferProcessor(),
        SteamCookieProcessor(),
        TradeOfferBufferProcessor(),
        ShopProcessor(),
        OfferProcessor(),
      ];
  List<RequirementItemProcessor<dynamic>>? transactionProcessors;

  RequirementChecker prepare() {
    final pool = processorPool;
    transactionProcessors = items
        .map((e) => pool.where(
              (element) => element.canProcess(item: e),
            ))
        .reduce((value, element) => List.from(value)..addAll(element))
        .toList();
    return this;
  }

  /// 整个校验是否耗时
  bool get isHeavy =>
      transactionProcessors?.any((element) => element.isHeavy) ?? false;

  Future<RequirementItemProcessor<dynamic>?> check(
      {Response<dynamic>? response}) async {
    if (transactionProcessors == null) {
      return null;
    }
    for (final transaction in transactionProcessors!) {
      final ret = await transaction.match(response: response);
      if (ret) {
        return transaction;
      }
    }
    return null;
  }
}

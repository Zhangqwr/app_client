library requirement_checker;

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/api/server_error_code.dart';
import 'package:cs2go_app/constants/business_type.dart';
import 'package:cs2go_app/constants/user-preferences-key.dart';
import 'package:cs2go_app/dialogs/account_forbidden_dialog.dart';
import 'package:cs2go_app/dialogs/balance_deficient_dialog.dart';
import 'package:cs2go_app/dialogs/buy_forbidden_dialog.dart';
import 'package:cs2go_app/dialogs/cash_balance_deficient_dialog.dart';
import 'package:cs2go_app/dialogs/inventory_full_dialog.dart';
import 'package:cs2go_app/dialogs/offer_forbidden_dialog.dart';
import 'package:cs2go_app/dialogs/order_not_exist_dialog.dart';
import 'package:cs2go_app/dialogs/server_response_message_dialog.dart';
import 'package:cs2go_app/dialogs/shop_forbidden_dialog.dart';
import 'package:cs2go_app/dialogs/shop_offline_dialog.dart';
import 'package:cs2go_app/dialogs/steam_apikey_invalid_dialog.dart';
import 'package:cs2go_app/dialogs/steam_composite_invalid_dialog.dart';
import 'package:cs2go_app/dialogs/steam_cookie_invalid_dialog.dart';
import 'package:cs2go_app/dialogs/steam_guard_invalid_dialog.dart';
import 'package:cs2go_app/dialogs/steam_inventory_invalid_dialog.dart';
import 'package:cs2go_app/dialogs/steam_register_time_unavailable_dialog.dart';
import 'package:cs2go_app/dialogs/steam_sell_all_info_dialog.dart';
import 'package:cs2go_app/dialogs/steam_trade_link_invalid_dialog.dart';
import 'package:cs2go_app/dialogs/steam_untradable_dialog.dart';
import 'package:cs2go_app/dialogs/sticker_confirm_dialog.dart';
import 'package:cs2go_app/dialogs/too_much_order_dialog.dart';
import 'package:cs2go_app/dialogs/too_much_tradeoffer_dialog.dart';
import 'package:cs2go_app/dialogs/too_much_waiting_pay_dialog.dart';
import 'package:cs2go_app/dialogs/too_much_want_by_accessory_dialog.dart';
import 'package:cs2go_app/dialogs/want_offer_item_not_exist_dialog.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/config_store.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/provider/game_select.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_item_checker_mapper.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:openapi/openapi.dart';
import 'package:sp_util/sp_util.dart';

import '../../dialogs/too_much_withdraw_dialog.dart';

part './items/accessory_want_buffer_checker.dart';
part './items/account_checker.dart';
part './items/balance_checker.dart';
part './items/buy_checker.dart';
part './items/cash_balance_checker.dart';
part './items/inventory_buffer_checker.dart';
part './items/just_prompt_checker.dart';
part './items/login_checker.dart';
part './items/market_not_exist_checker.dart';
part './items/offer_checker.dart';
part './items/order_buffer_checker.dart';
part './items/order_not_exist_checker.dart';
part './items/payment_buffer_checker.dart';
part './items/phone_binding_checker.dart';
part './items/requirement_item_checker.dart';
part './items/sell_sticker_checker.dart';
part './items/server_message_checker.dart';
part './items/shop_checker.dart';
part './items/shop_offline_checker.dart';
part './items/shop_selling_buffer_checker.dart';
part './items/steam_all_info_checker.dart';
part './items/steam_apikey_checker.dart';
part './items/steam_composite_checker.dart';
part './items/steam_cookie_checker.dart';
part './items/steam_guard_checker.dart';
part './items/steam_inventory_public_checker.dart';
part './items/steam_partner_tradable_checker.dart';
part './items/steam_register_time_checker.dart';
part './items/steam_tradable_checker.dart';
part './items/steam_trade_link_checker.dart';
part './items/trade_offer_buffer_checker.dart';
part './items/want_not_exist_checker.dart';
part './items/withdraw_buffer_checker.dart';
part './requirement_item.dart';

/// 异常状态检查器。
class RequirementChecker {
  /// 预设的检查项目。会自动添加到每次检查中
  static List<RequirementItem> _preset = [];

  /// 重置预设项目
  static void resetPresets(List<RequirementItem> items) {
    _preset.clear();
    _preset.addAll(items);
  }

  /// 需要检查的项目。默认全部检查。在所有检查项目中，只提醒第一个未通过的项目。
  final List<RequirementItem> items;

  RequirementChecker.only({
    required this.items,
  }) : _mixinItems = List<dynamic>.from(items);

  /// 多次拼接后的结果
  final List<dynamic> _mixinItems;

  /// 拼接多个手动生成的校验器
  concat(List<RequirementItemChecker<dynamic>> items) {
    if (_mixinItems.isEmpty && this.items.isNotEmpty) {
      _mixinItems.addAll(this.items);
    }
    _mixinItems.addAll(items);
  }

  /// 一次校验过程中的所有处理器。 type RequirementItem or RequirementItemProcessor
  List<RequirementItemChecker<dynamic>>? _transactionProcessors;
  _prepare() {
    if (_transactionProcessors != null) {
      return;
    }

    if (_mixinItems.isEmpty && items.isNotEmpty) {
      _mixinItems.addAll(items);
    }
    _mixinItems.addAll(_preset);

    _transactionProcessors = _mixinItems.map((e) {
      if (e is RequirementItem) {
        return e.toProcessor();
      } else if (e is RequirementItemChecker) {
        return e;
      }
      throw "type error";
    }).toList();
  }

  /// 整个校验是否耗时
  bool isHeavy() {
    _prepare();
    return _transactionProcessors?.any((element) => element.isHeavy) ?? false;
  }

  Future<RequirementItemChecker<dynamic>?> check(
      {Response<dynamic>? response}) async {
    _prepare();

    if (_transactionProcessors == null || _transactionProcessors!.isEmpty) {
      return null;
    }

    for (final transaction in _transactionProcessors!) {
      final ret = await transaction.match(response: response);
      if (ret) {
        return transaction;
      }
    }
    return null;
  }
}

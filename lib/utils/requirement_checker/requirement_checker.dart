library requirement_checker;

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/api/server_error_code.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/utils/extension_context_loading.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:cs2go_app/widgets/dialog/buy_dialogs.dart';
import 'package:cs2go_app/widgets/dialog/steam_dialogs.dart';
import 'package:cs2go_app/widgets/dialog/user_dialogs.dart';
import 'package:cs2go_app/widgets/dialog/want_dialogs.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

part './requirement_item.dart';
part './requirement_local_checker.dart';
part './requirement_response_checker.dart';

/// 内部过程监视回调
typedef RequirementCheckerInspector = Function();

/// 异常状态检查器。
/// 不要直接使用该类。使用其子类:
/// RequirementResponseChecker：对网络请求的响应做检查。
/// RequirementLocalChecker，本地预检。非网络检查均使用该类。
class RequirementChecker {
  /// 弹窗依赖的context
  final BuildContext context;

  /// 需要检查的项目。默认全部检查。在所有检查项目中，只提醒第一个未通过的项目。
  final List<RequirementItem> items;

  /// 是否在需要网络请求的项目使用loading。默认true
  final bool enableLoadingWhenNetworkingCheck;

  /// 是否在校验项目未通过时执行默认处理（弹窗、跳转等）。默认true
  final bool enableDefaultProcessing;

  /// 提示错误信息弹窗显示之前的回调。在[enableDefaultProcessing]为true是生效。
  final RequirementCheckerInspector? beforeProcessing;

  /// 提示错误信息弹窗显示之后的回调。在[enableDefaultProcessing]为true是生效。
  final RequirementCheckerInspector? afterProcessing;

  RequirementChecker(this.context,
      {this.items = RequirementItem.values,
      this.enableLoadingWhenNetworkingCheck = true,
      this.enableDefaultProcessing = true,
      this.beforeProcessing,
      this.afterProcessing});

  /// 执行具体的验证过程。返回不和要求的条目
  Future<List<RequirementItem>> validate() async {
    return [];
  }

  /// 检查依赖项是否全部正常。
  /// true: 全部正常
  /// false: 存在不满足的依赖，会跳转或弹窗。但只会处理第一个不满足的依赖项。
  /// 多个操作（如多个弹窗或弹窗+跳转）会引起困惑。
  Future<bool> check() async {
    if (enableLoadingWhenNetworkingCheck && _containAsyncItems) {
      context.showLoading();
    }
    final result = await validate();
    if (enableLoadingWhenNetworkingCheck && _containAsyncItems) {
      context.hideLoading();
    }

    for (final item in result) {
      _processItem(item);
      return false;
    }
    return true;
  }

  /// 需要检查的项目是否包含网络项目
  bool get _containAsyncItems {
    final networkingItems = [RequirementItem.shop];
    return items.any((element) => networkingItems.contains(element));
  }

  _processItem(RequirementItem item) {
    switch (item) {
      case RequirementItem.account:
        _processByTask(() => presentAccountForbiddenDialog(context));
        break;
      case RequirementItem.shop:
        _processByTask(() => presentShopForbiddenDialog(context));
        break;
      case RequirementItem.steamApiKey:
        _processByTask(() {
          presentSteamApiKeyInvalidDialog(context);
        });
        break;
      case RequirementItem.steamTradeLink:
        _processByTask(() {
          presentSteamTradeURLInvalidDialog(context);
        });
        break;
      case RequirementItem.steamInventoryPublic:
        _processByTask(() {
          presentSteamInventoryDialog(context);
        });
        break;
      case RequirementItem.login:
        _processByTask(() => context.router.pushNamed(RouteName.login));
        break;
      case RequirementItem.steamCookie:
        _processByTask(() {
          presentSteamCookieInvalidDialog(context);
        });
        break;
      case RequirementItem.buy:
        _processByTask(() => presentBuyForbiddenDialog(context));
        break;
      case RequirementItem.inventoryBuffer:
        _processByTask(() => presentInventoryFullDialog(context));
        break;
      case RequirementItem.orderCountBuffer:
        _processByTask(() => presentTooMuchOrderDialog(context));
        break;
      case RequirementItem.tradeOfferBuffer:
        _processByTask(() => presentTooMuchTradeOfferDialog(context));
        break;
      case RequirementItem.waitingPayBuffer:
        _processByTask(() => presentTooMuchWaitingPayDialog(context));
        break;
      case RequirementItem.steamTrade:
        _processByTask(() => presentSteamTradeUnusableDialog(context));
        break;
      case RequirementItem.accessoryWantBuffer:
        _processByTask(() => presentAccessoryTooMuchWantDialog(context));
        break;
      case RequirementItem.offer:
        _processByTask(() => presentOfferForbiddenDialog(context));
        break;
    }
  }

  _processByTask(Function() task) {
    if (enableDefaultProcessing) {
      if (beforeProcessing != null) {
        beforeProcessing!();
      }
      task();
      if (afterProcessing != null) {
        afterProcessing!();
      }
    }
  }
}

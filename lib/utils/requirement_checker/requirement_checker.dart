library requirement_checker;

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/api/server_error_code.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:cs2go_app/widgets/dialog/dialog_presenter.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

part './requirement_item.dart';
part './requirement_local_checker.dart';
part './requirement_response_checker.dart';

/// 内部过程监视回调
typedef RequirementCheckerInspector = Function();

/// steam状态检查器
class RequirementChecker {
  /// 弹窗依赖的context
  final BuildContext context;

  /// 需要检查的项目。默认全部检查。在所有检查项目中，只提醒第一个未通过的项目。
  final List<RequirementItem> items;

  /// 是否在steam信息无效的时候弹窗。默认true
  final bool enableDialog;

  /// 提示steam错误信息弹窗显示之前的回调。在[enableDialog]为true是生效。
  final RequirementCheckerInspector? beforeDialog;

  /// 提示steam错误信息弹窗显示之后的回调。在[enableDialog]为true是生效。
  final RequirementCheckerInspector? afterDialog;

  RequirementChecker(this.context,
      {this.items = RequirementItem.values,
      this.enableDialog = true,
      this.beforeDialog,
      this.afterDialog});

  /// 执行具体的验证过程。返回不和要求的条目
  Future<List<RequirementItem>> validate() async {
    return [];
  }

  /// 检查依赖项是否全部正常。
  /// true: 全部正常
  /// false: 存在不满足的依赖，会跳转或弹窗。但只会处理第一个不满足的依赖项。
  /// 多个操作（如多个弹窗或弹窗+跳转）会引起困惑。
  Future<bool> check() async {
    final result = await validate();
    if (result.isEmpty) {
      return true;
    }
    for (final item in result) {
      _processItem(item);

      /// 一次提醒多个
      break;
    }
    return false;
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
      case RequirementItem.steamInventory:
        _processByTask(() {
          presentSteamInventoryDialog(context);
        });
        break;
      case RequirementItem.login:
        context.router.pushNamed(RouteName.login);
        break;
      case RequirementItem.steamCookie:
        // TODO: Handle this case.
        break;
    }
  }

  _processByTask(Function() task) {
    if (enableDialog) {
      if (beforeDialog != null) {
        beforeDialog!();
      }
      task();
      if (afterDialog != null) {
        afterDialog!();
      }
    }
  }
}

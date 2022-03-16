library requirement_checker;

import 'package:cs2go_app/api/server_error_code.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:cs2go_app/widgets/dialog/steam_info_invalid_dialog.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

part './requirement_item.dart';
part './requirement_local_checker.dart';
part './requirement_response_checker.dart';

/// 验证结果
enum SteamCheckerResult { unknown, normal, invalidApiKey, invalidTradeLink }

/// 内部过程监视回调
typedef RequirementCheckerInspector = Function();

/// steam状态检查器
class RequirementChecker {
  /// 弹窗依赖的context
  final BuildContext context;

  /// 需要检查的项目。默认全部检查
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
  List<RequirementItem> validate() {
    return [];
  }

  /// 检查response的steam状态。
  /// true: steam状态正常
  /// false: steam 状态异常，会有弹窗
  Future<bool> check() async {
    final result = validate();
    if (result.isEmpty) {
      return true;
    }
    for (final item in result) {
      switch (item) {
        case RequirementItem.account:
          // TODO: Handle this case.
          break;
        case RequirementItem.shop:
          // TODO: Handle this case.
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
          _processByTask(() => toastInfo('库存未公开'));
          break;
      }
    }

    return false;
  }

  _processByTask(Function() task) async {
    if (enableDialog) {
      if (beforeDialog != null) {
        beforeDialog!();
      }
      await task();
      if (afterDialog != null) {
        afterDialog!();
      }
    }
  }
}

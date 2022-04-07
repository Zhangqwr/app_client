import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:flutter/cupertino.dart';

/// 用户封禁 弹窗
Future<DialogPopValue?> presentAccountForbiddenDialog(BuildContext context,
    {String? title, DateTime? allowed}) {
  final content =
      "检测到您绑定的Steam账号${defaultUserModel.user != null ? '【${defaultUserModel.user!.steamName}】' : ''}暂不能交易，无法使用购买、上架、求购、供应功能";
  return AppDialog<DialogPopValue?>(
    title: title ?? '账号封禁',
    content: allowed != null
        ? content + '。\n\n解封日期：{${allowed.formattedByYYYYMMDDHHMMSS}}'
        : content,
    // delayed: AppDialog.defaultDelay,
    actions: [
      AppDialogAction.cancel(
        title: '查看帮助',
        onTap: () {
          AppDialog.dismissOf(context,
              result: DialogPopValueNavigate(routeName: RouteName.helpCenter));
          context.router.pushNamed(RouteName.helpCenter);
        },
      ),
      AppDialogAction.confirm(
        onTap: () {
          AppDialog.dismissOf(context, result: DialogPopValueOk());
        },
      ),
    ],
  ).present(context);
}

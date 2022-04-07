import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:flutter/cupertino.dart';

/// 供应求购能力封禁 弹窗
Future<DialogPopValue?> presentOfferForbiddenDialog(BuildContext context,
    {String? title, DateTime? allowed}) {
  return AppDialog<DialogPopValue?>(
    title: title ?? '供应封禁',
    content: '检测到您的账号已违规，已封禁供应功能，请稍后再试！',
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

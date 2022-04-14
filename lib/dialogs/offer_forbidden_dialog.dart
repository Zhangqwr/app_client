import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:flutter/cupertino.dart';

/// 供应求购能力封禁 弹窗
Future<DialogPopValue?> presentOfferForbiddenDialog(BuildContext context,
    {String? title, DateTime? allowed}) {
  return AppDialog<DialogPopValue?>(
    title: title ?? S.current.supplyViolation,
    content: S.current.accountViolationRemindMsg,
    // delayed: AppDialog.defaultDelay,
    actions: [
      AppDialogAction.border(
        title: S.current.lookHelps,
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

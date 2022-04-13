import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:flutter/cupertino.dart';

/// 用户封禁 弹窗
Future<DialogPopValue?> presentAccountForbiddenDialog(BuildContext context,
    {String? title, DateTime? allowed}) {
  final content = S.current.yourAccountForbidden(defaultUserModel.user != null
      ? '【${defaultUserModel.user!.steamName}】'
      : '');
  return AppDialog<DialogPopValue?>(
    title: title ?? S.current.accountForbidden,
    content: allowed != null
        ? content +
            '。\n\n${S.current.openDate}：{${allowed.formattedByYYYYMMDDHHMMSS}}'
        : content,
    // delayed: AppDialog.defaultDelay,
    actions: [
      AppDialogAction.cancel(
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

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:flutter/cupertino.dart';

/// steam 库存未公开 弹窗
Future<DialogPopValue?> presentSteamInventoryDialog(BuildContext context,
    {String? title}) {
  return AppDialog<DialogPopValue?>(
    title: title ?? 'Steam信息丢失',
    content: '{Steam 库存未公开}，请前往公开。',
    // delayed: AppDialog.defaultDelay,
    actions: [
      AppDialogAction.cancel(
        onTap: () {
          Navigator.pop(context, DialogPopValueCancel());
        },
      ),
      AppDialogAction.confirm(
        onTap: () {
          Navigator.pop(context,
              DialogPopValueNavigate(routeName: RouteName.steamSettings));
          context.router.pushNamed(RouteName.steamSettings);
        },
      ),
    ],
  ).present(context);
}

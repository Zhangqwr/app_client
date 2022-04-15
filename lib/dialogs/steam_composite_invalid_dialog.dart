import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:flutter/cupertino.dart';

/// steam的混合错误提示
Future<DialogPopValue?> presentSteamCompositeInvalidDialog(
  BuildContext context, {
  String? title,
}) {
  return AppDialog<DialogPopValue>(
    title: title ?? S.current.mineMenuItemTitleShopSet,
    content: S.current.openShopNeeds +
        '\n{* ${S.current.makeSteamInventoryVisible}\n{* ${S.current.bindSteamTradeLink}\n{* ${S.current.bindSteamApiKey}\n${S.current.openShopAfterUpdate}',
    actions: [
      AppDialogAction.cancel(
        onTap: () =>
            AppDialog.dismissOf(context, result: DialogPopValueCancel()),
      ),
      AppDialogAction.confirm(
        title: S.current.steamConfig,
        onTap: () {
          AppDialog.dismissOf(context,
              result:
                  DialogPopValueNavigate(routeName: RouteName.steamSettings));
          context.router.pushNamed(RouteName.steamSettings);
        },
      )
    ],
  ).present(context);
}

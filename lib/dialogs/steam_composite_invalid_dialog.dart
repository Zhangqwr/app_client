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
    content:
        '开启店铺需要：\n{1.公开steam 库存}\n{2.绑定steam 交易链接}\n{3.绑定steam API KEY}\n更新后再开启店铺。',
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

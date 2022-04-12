import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/routes/routers_shop.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:flutter/cupertino.dart';

/// 店铺关闭 弹窗
Future<DialogPopValue?> presentShopOfflineDialog(BuildContext context,
    {String? title}) {
  return AppDialog<DialogPopValue?>(
    title: title ?? S.current.shopOffline,
    content: S.current.shopOfflineAreYouSureSell,
    barrierDismissible: false,
    // delayed: AppDialog.defaultDelay,
    actions: [
      AppDialogAction.confirm(
        title: S.current.mineMenuItemTitleShopSet,
        onTap: () {
          Navigator.pop(context,
              DialogPopValueNavigate(routeName: ShopRoutesName.shopSetting));
          context.router.pushNamed(ShopRoutesName.shopSetting);
        },
      ),
      AppDialogAction.confirm(
        title: S.current.continueOnSell,
        onTap: () {
          Navigator.pop(context, DialogPopValueOk());
        },
      ),
    ],
  ).present(context);
}

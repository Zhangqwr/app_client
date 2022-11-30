import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/routes/routes_setting.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:flutter/cupertino.dart';

/// steam的混合错误提示
Future<DialogPopValue?> presentSteamCompositeInvalidDialog(
  BuildContext context, {
  String? title,
}) {
  // 打点：公开库存弹窗显示
  EventTrackerInventory.inventoryPanelShow();
  return AppDialog<DialogPopValue>(
    title: title ?? S.current.mineMenuItemTitleShopSet,
    content: S.current.openShopNeeds +
        '\n{* ${S.current.makeSteamInventoryVisible}}\n{* ${S.current.bindSteamTradeLink}}\n{* ${S.current.bindSteamApiKey}}\n${S.current.openShopAfterUpdate}',
    actions: [
      AppDialogAction.cancel(
        onTap: () => AppDialog.dismiss(context, DialogPopValueCancel()),
      ),
      AppDialogAction.confirm(
        title: S.current.steamConfig,
        onTap: () {
          AppDialog.dismiss(
              context,
              DialogPopValueNavigate(
                  routeName: SettingRouteNames.steamSetting));
          // 打点：【弹窗】点击前往设置库存
          EventTrackerInventory.inventoryPanelClickSetBtn();
          context.router.pushNamed(SettingRouteNames.steamSetting);
        },
      )
    ],
  ).present(context);
}

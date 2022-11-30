import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/routes/routers_shop.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:flutter/cupertino.dart';

/// 店铺关闭 弹窗
/// 店铺离线不再允许上架
Future<DialogPopValue?> presentShopOfflineDialog(BuildContext context,
    {String? title}) {
  // 打点：【离线弹窗】店铺离线
  EventTrackerInventory.shopOfflinePanelShow();
  return AppDialog<DialogPopValue?>(
    title: title ?? S.current.shopOffline,
    content: S.current.cannotSellWhenShopOffline,
    barrierDismissible: false,
    // delayed: AppDialog.defaultDelay,
    actions: [
      AppDialogAction.border(
        title: S.current.iSee,
        onTap: () {
          // 打点：【离线弹窗】点击继续上架
          // EventTrackerInventory.clickShopOfflinePanelContinue();
          Navigator.pop(context, DialogPopValueOk());
        },
      ),
      AppDialogAction.confirm(
        title: S.current.mineMenuItemTitleShopSet,
        onTap: () {
          Navigator.pop(context,
              DialogPopValueNavigate(routeName: ShopRoutesName.shopSetting));
        },
      ),
    ],
  ).present(context);
}

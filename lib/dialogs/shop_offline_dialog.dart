import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:flutter/cupertino.dart';

import '../routes/route_name.dart';

/// 店铺关闭 弹窗
Future<DialogPopValue?> presentShopOfflineDialog(BuildContext context,
    {String? title}) {
  return AppDialog<DialogPopValue?>(
    title: title ?? '店铺离线',
    content: "店铺已离线，上架物品不会进行展示，是否继续上架？",
    barrierDismissible: false,
    // delayed: AppDialog.defaultDelay,
    actions: [
      AppDialogAction.confirm(
        title: '设置店铺',
        onTap: () {
          Navigator.pop(context,
              DialogPopValueNavigate(routeName: RouteName.storeSettings));
          context.router.pushNamed(RouteName.storeSettings);
        },
      ),
      AppDialogAction.confirm(
        title: '继续上架',
        onTap: () {
          Navigator.pop(context, DialogPopValueOk());
        },
      ),
    ],
  ).present(context);
}

import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 提醒用户开启自动收货
Future<bool?> presentAutoReceiveGoodsDialog(BuildContext context) {
  return AppDialog<bool?>(
    title: S.current.autoReceiveGoods,
    content: S.current.autoReceiveGoodsDialogTip,
    // delayed: AppDialog.defaultDelay,
    actions: [
      AppDialogAction.cancel(
        title: S.current.iwantMoreThink,
        onTap: () {
          AppDialog.dismiss(context, false);
        },
      ),
      AppDialogAction.confirm(
        title: S.current.settingNow,
        onTap: () {
          AppDialog.dismiss(context, true);
        },
      ),
    ],
  ).present(context);
}

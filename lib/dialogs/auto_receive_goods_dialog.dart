import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/constants/user-preferences-key.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/routes_setting.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:sp_util/sp_util.dart';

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
          context.router.pushNamed(SettingRouteNames.autoReceiveSetting);
        },
      ),
    ],
  ).present(context);
}

/// 返回有没有去设置
Future<bool?> checkIfNeedsAutoReceiveGoodsTip(BuildContext context) async {
  final enabled = context.read<UserModel>().user?.isAutoReceive;
  final show = SpUtil.getBool(UserPreferencesKey.autoReceiveTip);
  if (enabled == false && show == false) {
    SpUtil.putBool(UserPreferencesKey.autoReceiveTip, true);
    return presentAutoReceiveGoodsDialog(context);
  }
  return false;
}

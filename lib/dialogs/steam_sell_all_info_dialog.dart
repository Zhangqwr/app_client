import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/routes_setting.dart';
import 'package:cs2go_app/utils/utils.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:flutter/material.dart';

class SteamAllInfoItem extends StatelessWidget {
  const SteamAllInfoItem({Key? key, required this.text, required this.finished})
      : super(key: key);

  final String text;
  final bool finished;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 5, bottom: 5),
      child: Row(
        children: [
          IconFont(
            finished ? IconNames.icon_success : IconNames.icon_fail,
            size: 14,
          ),
          Gaps.hGap5,
          Text(
            text,
            style: TextStyle(
              fontSize: 26.customFit,
              color: finished ? AppColors.color333 : AppColors.alarmRed,
              fontWeight: FontWeight.bold,
            ),
          )
        ],
      ),
    );
  }
}

Future<DialogPopValue?> presentSellSteamAllInfoNotMatchDialog(
    BuildContext context) {
  return AppDialog<DialogPopValue>(
      title: S.current.goodsToTheShelves,
      contentWidgets: [
        Container(
          width: double.infinity,
          child: Text(
            S.current.pleaseFillNextInfoBeforeSell,
            style: TextStyle(
              color: AppColors.color333,
              fontSize: 26.customFit,
              fontWeight: FontWeight.bold,
            ),
          ),
          padding: EdgeInsets.only(bottom: 5),
        ),
        SteamAllInfoItem(
          text: S.current.inventoryDisclosureSteam,
          finished: defaultUserModel.steamInventoryVisibilityIsEffective,
        ),
        SteamAllInfoItem(
          text: S.current.bindSteamTradeLink,
          finished: defaultUserModel.steamTradeUrlIsEffective,
        ),
        SteamAllInfoItem(
          text: S.current.bindSteamApiKey,
          finished: defaultUserModel.steamApiKeyIsEffective,
        ),
      ],
      actions: [
        AppDialogAction.cancel(onTap: () {
          AppDialog.dismiss(context, DialogPopValueCancel());
        }),
        AppDialogAction.confirm(
            title: S.current.goToSet,
            onTap: () {
              AppDialog.dismiss(
                  context,
                  DialogPopValueNavigate(
                      routeName: SettingRouteNames.steamSetting));
              context.router.pushNamed(SettingRouteNames.steamSetting);
            })
      ]).present(context);
}

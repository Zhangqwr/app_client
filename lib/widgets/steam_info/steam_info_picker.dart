import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/button/button.dart';
import 'package:cs2go_app/widgets/steam_info/header.dart';
import 'package:cs2go_app/widgets/steam_info/header_text.dart';
import 'package:cs2go_app/widgets/steam_info/loading.dart';
import 'package:cs2go_app/widgets/steam_info/notion.dart';
import 'package:cs2go_app/widgets/steam_info/section.dart';
import 'package:cs2go_app/widgets/steam_info/value.dart';
import 'package:flutter/material.dart';

typedef SteamInfoPickerResult = Function();

mixin SteamInfoPickerMixin<T extends StatefulWidget> on State<T> {}

/// Steam信息收集
class SteamInfoPicker extends StatefulWidget {
  const SteamInfoPicker({
    Key? key,
    this.autoMakeShopOnline = true,
    this.onResult,
  }) : super(key: key);

  /// 在所有信息设置完成后，是否触发自动上线店铺。默认true
  final bool autoMakeShopOnline;

  final SteamInfoPickerResult? onResult;

  @override
  State<SteamInfoPicker> createState() => _SteamInfoPickerState();
}

class _SteamInfoPickerState extends State<SteamInfoPicker> {
  _setTradeOfferAutomatic() {}
  _setTradeOfferManually() {}
  Widget _getTradeOfferTrailingWidget() {
    return Loading();
  }

  _setApiKeyAutomatic() {}
  _setApiKeyManually() {}

  _setInventoryAutomatic() {}
  _setInventoryManually() {}

  _setAll() {}

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: Dimens.screenPadding,
        right: Dimens.screenPadding,
      ),
      child: Column(
        children: [
          /// steam交易链接
          Section(
            header: Header(
              leading: HeaderText(S.current.tradeUrlSteam + "："),
              afterLeading: InkWell(
                onTap: _setTradeOfferManually,
                child: HeaderText(
                  '${S.current.goToGet}>>',
                  color: AppColors.primaryAuxiliaryYellow,
                  bold: true,
                  underline: true,
                ),
              ),
              trailing: AppButton.border(
                onPressed: _setTradeOfferAutomatic,
                text: S.current.obtain,
                padding:
                    const EdgeInsets.symmetric(vertical: 5, horizontal: 14),
                textStyle: const TextStyle(
                  fontSize: 11,
                  color: AppColors.primaryAuxiliaryYellow,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            body: Value(defaultUserModel.user?.steamTradeUrl ?? ''),
            margin: EdgeInsets.only(top: 36.customFit),
          ),

          /// api key
          Section(
            header: Header(
              leading: const HeaderText("Steam API KEY："),
              afterLeading: InkWell(
                onTap: _setApiKeyManually,
                child: HeaderText(
                  '${S.current.goToGet}>>',
                  color: AppColors.primaryAuxiliaryYellow,
                  bold: true,
                  underline: true,
                ),
              ),
              trailing: const Loading(),
            ),
            body: Value(
              defaultUserModel.user?.steamApiKey ?? '',
              security: true,
            ),
            footer: Notion(S.current.getApiKeyReasonTips),
            margin: EdgeInsets.only(top: 36.customFit),
          ),

          /// 库存
          Section(
            header: Header(
              leading: HeaderText(S.current.inventoryDisclosureSteam + "："),
              afterLeading: InkWell(
                onTap: _setInventoryManually,
                child: HeaderText(
                  '${S.current.goToPublic}>>',
                  color: AppColors.primaryAuxiliaryYellow,
                  bold: true,
                  underline: true,
                ),
              ),
              trailing: const Loading(),
            ),
            margin: EdgeInsets.only(top: 36.customFit),
          ),

          /// 说明
          Section(
            header: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Notion(
                  S.current.getSteamInfoRemindFirst,
                ),
                Notion(S.current.getSteamInfoRemindSecond),
                Notion(
                  S.current.getSteamInfoRemindHighlight,
                  color: AppColors.alarmRed,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routes_setting.dart';
import 'package:cs2go_app/widgets/yellow_button.dart';
import 'package:flutter/material.dart';

class UpdateSteam extends StatelessWidget {
  const UpdateSteam({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(
          height: 200,
        ),
        Text(
          S.current.steamIncompleteInformation,
        ),
        const SizedBox(
          height: Dimens.gap15,
        ),
        YellowButtonWidget(
          text: S.current.steamPerfectInformation,
          onPressed: () {
            NavigatorUtils.pushNamed(context, SettingRouteNames.steamSetting);
          },
        ),
      ],
    );
  }
}

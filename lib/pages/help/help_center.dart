import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/widgets/my_wrap.dart';
import 'package:flutter/material.dart';
import 'package:settings_ui/settings_ui.dart';

class HelpCenter extends StatelessWidget {
  const HelpCenter({Key? key}) : super(key: key);

  static const List<List<String>> helpData = [
    [
      '1. How to bind Guard?',
      'How to bind Guard?',
      'How to bind Guard?'
    ],
  ];

  SettingsTile _tile(int idx) {
    return SettingsTile(
        trailing: null,
        iosChevron: null,
        subtitleTextStyle: const TextStyle(color: AppColors.color000),
        backgroundColor: AppColors.appBackground,
        titleTextStyle: const TextStyle(color: AppColors.color000),
        title: helpData[idx][0],
        onPressed: (context) {
          NavigatorUtils.push(context, HelpDetailRoute(idx: idx));
        });
  }

  @override
  Widget build(BuildContext context) {
    return MyWrap.myScaffold(
        S.of(context).mineMenuItemTitleHelpCenter,
        context,
        Theme(
          // Create a unique theme with "ThemeData"
          data: ThemeData(
            brightness: Brightness.dark,
          ),
          child: MyWrap.mySettingsList([
            _tile(0),
          ]),
        ));
  }
}

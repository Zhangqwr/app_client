import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:flutter/material.dart';
import 'package:settings_ui/settings_ui.dart';

class MyWrap {
  static SettingsList mySettingsList(List<SettingsTile>? tiles) {
    return SettingsList(
      backgroundColor: AppColors.appBackground,
      lightBackgroundColor: AppColors.appBackground,
      darkBackgroundColor: AppColors.appBackground,
      sections: [
        SettingsSection(
          sectionBorderColor: const Color.fromARGB(0, 0, 0, 0),
          dividerColor: AppColors.divider,
          tiles: tiles,
        ),
      ],
    );
  }

  static Scaffold myScaffold(String title, BuildContext context, Widget? body) {
    return Scaffold(
      backgroundColor: AppColors.barBackground,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        centerTitle: true,
        backgroundColor: AppColors.barBackground,
        elevation: 0.0, //去掉阴影效果
      ),
      body: body,
    );
  }

  static Scaffold sellScaffold(BuildContext context, Widget? body) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: AppColors.appBackground,
        titleSpacing: 0.0,
        title: Container(
          constraints: const BoxConstraints(maxHeight: 40),
          child: ListView(
              scrollDirection: Axis.horizontal,
              semanticChildCount: 2,
              shrinkWrap: true,
              children: <Widget>[
                MaterialButton(
                  child: const Text('在售管理'),
                  onPressed: () {
                    NavigatorUtils.replaceNamed(context, RouteName.mySelling);
                  },
                ),
                MaterialButton(
                  child: const Text('从Steam上架'),
                  onPressed: () {
                    NavigatorUtils.replaceNamed(context, RouteName.mySells);
                  },
                ),
                MaterialButton(
                  child: const Text('等待发货'),
                  onPressed: () {
                    NavigatorUtils.replaceNamed(
                        context, RouteName.mySellSending);
                  },
                ),
              ]),
        ),
        actions: [
          IconButton(
            onPressed: () {
              NavigatorUtils.pushNamed(context, RouteName.mySettings);
            },
            icon: const Icon(Icons.recommend),
          ),
          IconButton(
            onPressed: () {
              NavigatorUtils.pushNamed(context, RouteName.mySettings);
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: body,
    );
  }

  static Scaffold wantScaffold(
      BuildContext context, int tabIndex, Widget? body) {
    final textStyle = const TextStyle();
    final highlightStyle =
        const TextStyle(fontSize: 20, fontWeight: FontWeight.bold);
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: AppColors.appBackground,
        titleSpacing: 0.0,
        title: Container(
          constraints: const BoxConstraints(maxHeight: 40),
          child: ListView(
              scrollDirection: Axis.horizontal,
              semanticChildCount: 2,
              shrinkWrap: true,
              children: <Widget>[
                MaterialButton(
                  child: Text('正在求购',
                      style: tabIndex == 0 ? highlightStyle : textStyle),
                  onPressed: () {
                    NavigatorUtils.replaceNamed(context, RouteName.myWanting);
                  },
                ),
                MaterialButton(
                  child: Text('求购记录',
                      style: tabIndex == 1 ? highlightStyle : textStyle),
                  onPressed: () {
                    NavigatorUtils.replaceNamed(context, RouteName.myWantLog);
                  },
                ),
                MaterialButton(
                  child: Text('发布求购',
                      style: tabIndex == 2 ? highlightStyle : textStyle),
                  onPressed: () {
                    NavigatorUtils.replaceNamed(
                        context, RouteName.myWantLaunch);
                  },
                ),
              ]),
        ),
        actions: [
          IconButton(
            onPressed: () {
              NavigatorUtils.pushNamed(context, RouteName.mySettings);
            },
            icon: const Icon(Icons.recommend),
          ),
          IconButton(
            onPressed: () {
              NavigatorUtils.pushNamed(context, RouteName.mySettings);
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: body,
    );
  }
}

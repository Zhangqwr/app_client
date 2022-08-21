import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/scroll_activated_app_bar_elevation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
        leading: const CustomBackButton(),
        title: Text(title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        centerTitle: true,
        backgroundColor: AppColors.barBackground,
        elevation: 0.0, //去掉阴影效果
      ),
      body: body,
    );
  }

  /// 自定义Scaffold
  /// title 页面标题
  /// hiddenElevation 隐藏导航条下面的阴影分割（默认在页面向上滑动时，会出现一个阴影分割）
  /// body 主题内容
  static Widget customScaffold(
      {required BuildContext context,
      required String title,
      bool? hiddenElevation,
      Widget? body}) {
    return ScrollActivatedAppBarElevation(
      elevationInitial: 0,
      elevationScrolled: hiddenElevation == true ? 0 : 0.2,
      builder: (BuildContext context, double appBarElevation) {
        return Scaffold(
          appBar: AppBar(
            leading: const CustomBackButton(),
            title: Text(title),
            elevation: appBarElevation,
          ),
          body: body,
        );
      },
    );
  }
}

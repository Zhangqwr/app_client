import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:app_client/constants/colors.dart';
import 'package:settings_ui/settings_ui.dart';

class MyWrap {
  static SettingsList mySettingsList(List<SettingsTile>? tiles) {
    return SettingsList(
      backgroundColor: AppColors.appBackground,
      lightBackgroundColor: AppColors.appBackground,
      darkBackgroundColor: AppColors.appBackground,
      sections: [
        SettingsSection(
          sectionBorderColor: Color.fromARGB(0, 0, 0, 0),
          dividerColor: AppColors.divider,
          tiles: tiles,
        ),
      ],
    );
  }

  static Scaffold myScaffold(String title, Widget? body) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        title: Text(title),
        centerTitle: true,
        backgroundColor: AppColors.appBackground,
      ),
      body: body,
    );
  }
}

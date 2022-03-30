import 'package:cs2go_app/constants/colors.dart';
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
}

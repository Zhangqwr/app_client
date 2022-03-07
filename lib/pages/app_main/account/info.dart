import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/widgets/my_wrap.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:settings_ui/settings_ui.dart';

SettingsTile _tile(String title, String? subTitle) {
  return SettingsTile(
      trailing: null,
      iosChevron: null,
      backgroundColor: AppColors.appBackground,
      title: title,
      subtitle: subTitle,
      titleTextStyle: const TextStyle(color: AppColors.settingTitle),
      subtitleTextStyle: const TextStyle(color: AppColors.settingTitle));
}

class AccountInfo extends StatelessWidget {
  const AccountInfo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    UserModel model = Provider.of<UserModel>(context);

    return Theme(
      // Create a unique theme with "ThemeData"
      data: ThemeData(
        brightness: Brightness.dark,
      ),
      child: MyWrap.myScaffold(
        "账号资料",
        context,
        MyWrap.mySettingsList([
          _tile('昵称', model.user!.email),
          _tile('账号', model.user!.email),
          _tile('绑定手机', model.user!.phoneNumber),
        ]),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:guard/constants/colors.dart';
import 'package:guard/models/view_model/user_model.dart';
import 'package:guard/widgets/my_wrap.dart';
import 'package:provider/provider.dart';
import 'package:settings_ui/settings_ui.dart';

SettingsTile _tile(String title, String? subTitle) {
  return SettingsTile(
      trailing: null,
      iosChevron: null,
      backgroundColor: AppColors.appBackground,
      title: title,
      subtitle: subTitle,
      titleTextStyle: TextStyle(color: AppColors.settingTitle),
      subtitleTextStyle: TextStyle(color: AppColors.settingTitle));
}

class AccountInfo extends StatelessWidget {
  AccountInfo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    UserModel model = Provider.of<UserModel>(context);

    return Theme(
        // Create a unique theme with "ThemeData"
        data: ThemeData(
        brightness:Brightness.dark,
    ),
    child:MyWrap.myScaffold(
      "账号资料",
      MyWrap.mySettingsList([
        _tile('昵称', model.nick()),
        _tile('VSN ID', model.user!.openId),
        _tile('VSN账号', model.user!.email),
        _tile('绑定手机', model.user!.phoneNumber),
        _tile('实名认证', model.realname()),
        _tile('注册时间', model.user!.createTime),
      ]),
    ),
    );
  }
}

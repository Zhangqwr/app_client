import 'package:app_client/constants/colors.dart';
import 'package:app_client/models/view_model/user_model.dart';
import 'package:app_client/pages/AppMain/account/components/BasicBtn/BasicBtn.dart';
import 'package:app_client/routes/navigator_util.dart';
import 'package:app_client/routes/routeName.dart';
import 'package:app_client/widgets/my_wrap.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:settings_ui/settings_ui.dart';

class SystemSettingPage extends StatelessWidget {
  SystemSettingPage({Key? key}) : super(key: key);
  bool isProcessing = false; // 处理中

  @override
  Widget build(BuildContext context) {
    var _userModel = Provider.of<UserModel>(context);
    return Theme(
      // Create a unique theme with "ThemeData"
      data: ThemeData(
        brightness: Brightness.dark,
      ),
      child: MyWrap.myScaffold(
          "系统设置",
          Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.max,
              textDirection: TextDirection.ltr,
              verticalDirection: VerticalDirection.down,
              children: <Widget>[
                Expanded(
                    child: SettingsList(
                  backgroundColor: AppColors.appBackground,
                  lightBackgroundColor: AppColors.appBackground,
                  darkBackgroundColor: AppColors.appBackground,
                  sections: [
                    SettingsSection(
                      sectionBorderColor: Color.fromARGB(0, 0, 0, 0),
                      dividerColor: AppColors.divider,
                      tiles: [
                        SettingsTile(
                          backgroundColor: AppColors.appBackground,
                          title: '账号安全',
                          trailing: Icon(Icons.arrow_forward_ios,
                              color: AppColors.settingTitle),
                          titleTextStyle:
                              TextStyle(color: AppColors.settingTitle),
                          onPressed: (context) {
                            NavigatorUtils.pushNamed(context, RouteName.safe);
                          },
                        ),
                        SettingsTile(
                          backgroundColor: AppColors.appBackground,
                          title: '消息推送',
                          trailing: Icon(Icons.arrow_forward_ios,
                              color: AppColors.settingTitle),
                          titleTextStyle:
                              TextStyle(color: AppColors.settingTitle),
                          onPressed: (context) {
                            NavigatorUtils.pushNamed(
                                context, RouteName.msgSetting);
                          },
                        ),
                        SettingsTile(
                          backgroundColor: AppColors.appBackground,
                          title: '关于我们',
                          trailing: Icon(Icons.arrow_forward_ios,
                              color: AppColors.settingTitle),
                          titleTextStyle:
                              TextStyle(color: AppColors.settingTitle),
                          onPressed: (context) {
                            NavigatorUtils.pushNamed(context, RouteName.about);
                          },
                        ),
                      ],
                    ),
                  ],
                )),
                Container(
                  margin: EdgeInsets.only(bottom: 50, left: 20, right: 20),
                  child: BasicBtn(
                    title: '退出登录',
                    color: isProcessing
                        ? AppColors.disabledBtn
                        : AppColors.primaryBtn, // 背景
                    onPressed: () => showDialog<String>(
                      context: context,
                      builder: (BuildContext context) => AlertDialog(
                        title: const Text('VSN'),
                        content: const Text('确定登出吗？'),
                        actions: <Widget>[
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('取消'),
                          ),
                          TextButton(
                            onPressed: () => {
                              _userModel.clearUser(),
                              context.router.popUntilRoot()
                            },
                            child: const Text('确定'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ])),
    );
  }
}

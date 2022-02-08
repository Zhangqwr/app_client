import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/AppMain/account/components/BasicBtn/BasicBtn.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:cs2go_app/widgets/my_wrap.dart';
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
    return MyWrap.myScaffold(
        "账号设置",
        context,
        Container(
          margin: EdgeInsets.only(top: 10),
          child: Column(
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
                      dividerColor: AppColors.appBackground,
                      tiles: [
                        SettingsTile(
                          backgroundColor: AppColors.barBackground,
                          title: '账号安全',
                          trailing: Icon(Icons.arrow_forward_ios,
                              color: AppColors.settingTitle,size: 15),
                          titleTextStyle:
                              TextStyle(color: AppColors.settingTitle),
                          onPressed: (context) {
                            NavigatorUtils.pushNamed(context, RouteName.accountSettings);
                          },
                        ),
                        SettingsTile(
                          backgroundColor: AppColors.barBackground,
                          title: '关于',
                          trailing: Icon(Icons.arrow_forward_ios,
                              color: AppColors.settingTitle,size: 15),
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
                        title: const Text('CS2GO'),
                        content: const Text('确定退出吗？'),
                        actions: <Widget>[
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('取消',style: TextStyle(color: AppColors.settingTitle)),
                          ),
                          TextButton(
                            onPressed: () => {
                              _userModel.clearUser(),
                              context.router.popUntilRoot()
                            },
                            child: const Text('确定',style: TextStyle(color: AppColors.settingTitle)),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ]),
        ));
  }
}

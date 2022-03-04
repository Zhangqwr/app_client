import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/AppMain/account/components/BasicBtn/BasicBtn.dart';
import 'package:cs2go_app/provider/global.p.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/widgets/my_wrap.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:settings_ui/settings_ui.dart';

class SystemSettingPage extends StatelessWidget {
  SystemSettingPage({Key? key}) : super(key: key);
  bool isProcessing = false; // 处理中

  @override
  Widget build(BuildContext context) {
    var _userModel = Provider.of<UserModel>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('设置'),
      ),
      body: Column(children: <Widget>[
        Expanded(
          child: ListView(
            children: [
              settingItemWidget('账号设置', '', true, () {
                NavigatorUtils.pushNamed(context, RouteName.accountSettings);
              }),
              settingItemWidget('消息推送', '', true, () {
                NavigatorUtils.pushNamed(context, RouteName.settingPushPage);
              }),
              settingItemWidget('关于', '', true, () {
                NavigatorUtils.pushNamed(context, RouteName.about);
              })
            ],
          ),
        ),
        Container(
          margin: const EdgeInsets.only(bottom: 50, left: 20, right: 20),
          child: BasicBtn(
            title: '退出登录',
            color: isProcessing
                ? AppColors.disabledBtn
                : AppColors.primaryBtn, // 背景
            onPressed: () => showDialog<String>(
              context: context,
              builder: (BuildContext context) => AlertDialog(
                title: const Text('CS2GO'),
                content: const Text('确定登出吗？'),
                actions: <Widget>[
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child:
                        const Text('取消', style: TextStyle(color: Colors.black)),
                  ),
                  TextButton(
                    onPressed: () async {
                      GlobalStore.showLoading(context);
                      try {
                        await _userModel.logout();
                        context.router.popUntilRoot();
                      } catch (e) {
                        toastInfo('退出失败');
                      }

                      GlobalStore.hideLoading(context);
                    },
                    child:
                        const Text('确定', style: TextStyle(color: Colors.black)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ]),
    );
  }
}

/*
创建设置列表样式Item
title 标题
value 内容
isShowArrow 是否显示箭头
onTap 点击回调
 */
Widget settingItemWidget(
    String title, String value, bool isShowArrow, GestureTapCallback? onTap) {
  Widget widget = GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            color: Colors.transparent, // 这里加一个颜色
            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            child: Row(
              children: [
                Text(title,
                    style: const TextStyle(
                        color: Colours.loginTextableColor,
                        fontSize: 17,
                        fontWeight: FontWeight.w500)),
                const Expanded(child: SizedBox()),
                Visibility(
                  visible: value.isNotEmpty,
                  maintainState: false,
                  child: Container(
                    margin: const EdgeInsets.only(right: 5),
                    child: Text(
                      value,
                      style: const TextStyle(color: Color(0xff666666)),
                    ),
                  ),
                ),
                Visibility(
                    visible: isShowArrow,
                    maintainState: false,
                    child: const Icon(Icons.arrow_forward_ios,
                        color: AppColors.settingTitle, size: 15))
              ],
            ),
          ),
          const Divider(height: 1, color: AppColors.settingDivider, indent: 15)
        ],
      ));
  return widget;
}

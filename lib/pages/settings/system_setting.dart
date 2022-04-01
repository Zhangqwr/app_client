import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/utils/extension_context_loading.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SystemSettingPage extends StatelessWidget {
  const SystemSettingPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var _userModel = Provider.of<UserModel>(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(S.of(context).setting),
      ),
      body: Column(children: <Widget>[
        Expanded(
          child: ListView(
            children: [
              settingItemWidget(S.of(context).settingAccount, '', true, () {
                NavigatorUtils.pushNamed(context, RouteName.accountSettings);
              }),
              settingItemWidget(S.of(context).settingLanguage,
                  S.of(context).languageCurrent, true, () {
                NavigatorUtils.pushNamed(context, RouteName.languageSettings);
              }),
              // 消息推送
              // settingItemWidget(S.of(context).settingPush, '', true, () {
              //   NavigatorUtils.pushNamed(context, RouteName.settingPushPage);
              // }),
              // Steam设置入口
              settingItemWidget(
                  S.of(context).mineMenuItemTitleSteamSet, '', true, () {
                NavigatorUtils.pushNamed(context, RouteName.steamSettings);
              }),
              settingItemWidget(S.of(context).settingAbout, '', true, () {
                NavigatorUtils.pushNamed(context, RouteName.about);
              })
            ],
          ),
        ),
        Container(
          margin: const EdgeInsets.only(bottom: 50, left: 20, right: 20),
          child: BtnCustomWidget(
              title: S.of(context).logOut,
              titleColor: AppColors.colorFFF,
              titleSize: 14,
              minHeight: 40,
              onPressed: () {
                AppDialog(
                  barrierDismissible: false,
                  title: 'CS2GO',
                  content: S.of(context).sureLogOut,
                  actions: [
                    AppDialogAction.cancel(
                      onTap: () {
                        context.router.pop();
                      },
                    ),
                    AppDialogAction.confirm(
                      onTap: () async {
                        context.showLoading();
                        final ret = await _userModel.logout();
                        context.hideLoading();
                        if (ret) {
                          context.router.popUntilRoot();
                        } else {
                          toastInfo(S.of(context).logOutError);
                        }
                      },
                    ),
                  ],
                ).present(context);
              }),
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
                        color: AppColors.color000,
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
                        color: AppColors.color000, size: 15))
              ],
            ),
          ),
          const Divider(height: 1, color: AppColors.settingDivider, indent: 15)
        ],
      ));
  return widget;
}
